return {
       "mfussenegger/nvim-jdtls",
       opts = {
         cmd = {
           "/Users/kabdullatif/.local/share/nvim/mason/bin/jdtls",
           "--java-executable",
           "/opt/homebrew/opt/openjdk@26/libexec/openjdk.jdk/Contents/Home/bin/java",
         },
         settings = {
           java = {
             configuration = {
               runtimes = {
                 {
                   name = "JavaSE-17",
                   path = "/opt/homebrew/opt/openjdk@17/libexec/openjdk.jdk/Contents/Home",
                 },
                 {
                   name = "JavaSE-26",
                   path = "/opt/homebrew/opt/openjdk@26/libexec/openjdk.jdk/Contents/Home",
                 },
               },
             },
           },
         },
       },
}
