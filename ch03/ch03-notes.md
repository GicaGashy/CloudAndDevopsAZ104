# Configure Azure REsources with Tools

## Compare Admin Tools

### Azure Portal
- view and manage resources
- viaul interface
- unified hub - training and docs
- Personalize your experience
- Mobile app
- Access the cloud shell
- One-off creation scenarios

### Azure Cloud Shell
- Interactive and browse resources
- Offers bash or powershell
- Authenticates automatically
- Provided on a per-session and per-user basis
- Temporary environment

### Azure PowerShell and CLI
- Command line programs
- Interactive and scripting modes
- Cross-platform
- Good for repeatable deployments
- Familiar coding experience



# Configure Resources with ARM Templates (Azure Resource Manager)

## Review ARM Template Advantages
- Improves consistency and promotes reuse
- Reduces manual, error prone and repetitive tasks
- Express complex deployments
- Express requirements through code
- Provides validation tasks
- Modular and can be linked
- Simplifies orchestration

## Explore the JSON Template Schema
- Defines all the resources manager resources in a deployment
- Written in JSON
- A collection of key-value pairs
- Each key is a string
- Each value can be a string, number, boolean expression, list of values, object, or another JSON structure

## Consider Azure Bicep Files
- Simpler syntax for writing templates
- Smaller module files you can reference from a main template
- Automatically detect dependencies between your resources
- VSC extension with validation and IntelliSense

- labs: LAB03B, LAB03C, LAB03D