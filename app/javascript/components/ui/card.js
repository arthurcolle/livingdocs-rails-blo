import { cn } from "../../utils/cn"

function Card(props) {
  const { className, ...rest } = props;
  return {
    className: cn(
      "rounded-lg border border-border bg-card text-card-foreground shadow-sm",
      className
    ),
    ...rest
  };
}

function CardHeader(props) {
  const { className, ...rest } = props;
  return {
    className: cn("flex flex-col space-y-1.5 p-6", className),
    ...rest
  };
}

function CardTitle(props) {
  const { className, ...rest } = props;
  return {
    className: cn(
      "text-2xl font-semibold leading-none tracking-tight",
      className
    ),
    ...rest
  };
}

function CardDescription(props) {
  const { className, ...rest } = props;
  return {
    className: cn("text-sm text-muted-foreground", className),
    ...rest
  };
}

function CardContent(props) {
  const { className, ...rest } = props;
  return {
    className: cn("p-6 pt-0", className),
    ...rest
  };
}

function CardFooter(props) {
  const { className, ...rest } = props;
  return {
    className: cn("flex items-center p-6 pt-0", className),
    ...rest
  };
}

export { Card, CardHeader, CardTitle, CardDescription, CardContent, CardFooter }