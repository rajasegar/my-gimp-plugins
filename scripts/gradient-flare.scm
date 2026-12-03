(script-fu-register
 "script-fu-gradient-flare-animation"
  "Gradient-Flare-Animation"
  "Create a gradient flare animation by increasing radius for every frame"
  "Rajasegar Chandran"
  "Rajasegar Chandran"
  "July 2025"
  ""
  SF-ADJUSTMENT "Width (pixels)" '(1000 2 9999 1 10 0 1)
  SF-ADJUSTMENT "Height (pixels)" '(1000 2 9999 1 10 0 1)
  SF-ADJUSTMENT "Frames" '(30 2 999 1 10 0 1)
  SF-OPTION "Flare" '("Bright_Star" "Classic" "Default" "Distant_Sun" "GFlare_101" "GFlare_102" "Hidden_Planet")
)

(script-fu-menu-register "script-fu-gradient-flare-animation"
                         "<Image>/Filters/Testing")

(define flares '("Bright_Star" "Classic" "Default" "Distant_Sun" "GFlare_101" "GFlare_102" "Hidden_Planet"))


(define (script-fu-gradient-flare-animation
         width height frames flare)
  (script-fu-use-v3)
  (let* ((img   (gimp-image-new width height RGB))
         (background   (gimp-layer-new img "Background" width height RGB-IMAGE 100 LAYER-MODE-NORMAL)))
    
    (gimp-image-insert-layer img background 0 0)
    ;; Fill the background layer with a solid color
    (gimp-context-set-background '(0 0 0))
    (gimp-drawable-fill background FILL-BACKGROUND)

    (gimp-image-undo-group-start img)

    (do ((i 1 (+ i 1)))
        ((= i (+ 1 frames)))
      (let ((layer   (gimp-layer-new img "Layer" width height RGB-IMAGE 100 LAYER-MODE-NORMAL)))

        (gimp-image-insert-layer img layer 0 0)
        (gimp-drawable-fill layer FILL-BACKGROUND)
        (plug-in-gflare #:run-mode RUN-NONINTERACTIVE
                        #:image img
                        #:drawables (vector layer)  
                        #:gflare-name (list-ref flares flare)
                        #:center-x (/ width 2)
                        #:center-y (/ height 2)
                        ;; #:vector-length (* 100 i)
                        #:radius (+ (* 1 i) 100)
                        )
        ))

    (gimp-image-undo-group-end img)

    ;; Display the image
      (gimp-display-new img)))


