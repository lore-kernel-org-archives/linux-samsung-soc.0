Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627570;
	b=jlSkw3LEi/XXLr+MwywdcrXwFNoi9gfA7UgTHY61K0Z8EYqKqWRLYGFftdr1kmc0zEGC
	 DoQkyfBh81HcpM0k+7KCimEM8Mt5O/Pw3eBaCgAf1lt9x08rhye/uJYBNWqlpKEXa4+6E
	 G7N8n1zXTIX/mB36tdNY1P8HLi/lzlOw4p6F0zy7qi35LR1pEpQPKRXsGvOaHSaiJYd4l
	 Gq7JNSRu8OKE3bmvY9Fg4I21lQ2+Fe39klY7Fgsn/IdLpQq43CBMz6iMnMZ0kqDWW4Yi4
	 uv9KuayR/nBG9K4jthoaTU4407DhTmXSiR8m+YtJadkTMwy6saicsi2J2Mq+Qum87jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=QW7fsBNDXwURmNyqr8Or/0qq/IwA8z54jX7xY9tONAk=;
	b=Hg9rs9Va65xXPpq7ySclt8E6JVEAwXPNtDqqeE+DhDvRXu1oAJmZmmRPm2oOgCbw0Vl/
	 jptSFcIiFkuCjhQPcP03tPMi4kPticWGFq3/4FtTuiGB2QBAFRCp8gXNlypcMDqTiY6Zw
	 DGKluz0vtsP0sIff0sFTjTnpwpDxUo7AZoQGnWIX6PapVY05pjfkQPQ8PQCPXE5Nl+S/f
	 /BCSSjQyL0L2Dvl7N+XXqZlTAvHjhh59byHJwtfo6RhmOjzfZmLd9Gxj4iAoyUNlvrj4M
	 Ph481hwu3ZpMG2jMUkLLQ2ozAR4yPoSWycjJTf/T8jdN94uwHRDF7bP8FavUzAPCp4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=etueLRgA;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFDEC606A686
	for <linux-samsung-soc@vger.kernel.org>; Wed, 30 Dec 2026 10:46:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFDEC606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=etueLRgA
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso7631031a12.3
        for <linux-samsung-soc@vger.kernel.org>; Wed, 30 Dec 2026 02:46:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627568; x=1799232368; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QW7fsBNDXwURmNyqr8Or/0qq/IwA8z54jX7xY9tONAk=;
        b=etueLRgAZO0jYRc5m+84XnOW7KnZm7LGsrptBBTQWSxQmJnzOiujcSMMAr8CCXFbsQ
         XbUiPA37+czJa2vI8eIS6k5l/RB+wdJNExiCW3eO5EISReMF1f0DuIXHdUtPjsNFkmmp
         siF2Bzp0YoLBB+Vuz6uwjk5gfJN58MLXSAZb1qT5lrWcOufA/FwPZ8MTOFVcEwWdkek9
         Jqzo24uS6xMC3Xf8JFjNVZcYvYsDCjjxp9TKjhoHCLSiQXAtw0hYo5F9QSFhViVE9KPX
         LOE9i3XJkO63ewACXKdgykOSnaPe36qpWjiSffe65BTcokLryyOEwEDK0Z5plNt0Qk8Q
         /esA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627568; x=1799232368;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QW7fsBNDXwURmNyqr8Or/0qq/IwA8z54jX7xY9tONAk=;
        b=XSYCcc6OxIczbT/OHuAery+ZQwyo2G/RRjgBst66arOX5YnjbfbbcN6r6RDK9BivkJ
         NWMnFOKb9m9HJHCLrNSvRPiw9s7S2BAqBK6Vu4WnJfIdzf6CkI4GNBI/XwRIBSkXW5wM
         pZb362L5RHIo33uQ7JDXVkb9zOcxeHH8pRMROCns1J04WWD7ja+wqbiXx2zPsQGo3Jad
         c9fig2eA4NbYCBBEDmBI0OyyNZSrcftWO4bVC7dofkTLASFDyoQ0WPuTVI+fP+Eg5mvU
         21RPjgtfxdQhEclmSpaDjk/PGncF/2SiI0VNdgsphUb3DUCKhAa3iHhCBHVr9ObAq4rR
         x2eQ==
X-Forwarded-Encrypted: i=1; AL+hErHR8e9EeUF2z4RaBEmEHyl2J7kSBsusWMpehqGgj7yGXFDLwQG5SY6Mjb6GXf0zuY9U4qcKgNPdWGzOrINfdXAsTA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFTWc/tnX/ZPiyaHEQ3qSr89MenZFkOFKTsmxhXQot+yCRVOEay
	j4cR6YyGqmOF1a7WlBKj+8aUtXiaXujkcV/OKgbL+70pfh0M0d+rfHDyXAWciBtlrN8=
X-Gm-Gg: AZFdTZey4WAw68anzDY0Upx7FI4QGnXdY7+aqzQ8lB/+UyBEXDS72JdDS3ywsxe+FUv
	0ZjqlbSbUeNhpGy+66KevP1tDxa3CcnzOqrwJKpjStyNC050+dW4vrt3j/APthL9hWWE4amBs5K
	G4ZeNUkxKC7Z5PG0PgtU0S+pAnS09UcB51nd0TGIu6w1AWtrBf+daUoUuqrVfKxhnyiCvhrV1US
	HIkeYc4Os5DIcBx8bWHA6UdOZUFdar5y5M0gl7K6Z176cK+e9YGfXDa6sHGagoj+ys4oJB764P0
	G9C9/4U+WtyMTyFT5fx+H8Z5GYGHYIya5+jNu/VYE5IwRGE8+hDqtDauPcVpc61GYfILwpu8CBE
	GWXCK5gnuLUEIvRigf07C5WsWCnMH324rlk08k/QP/TF1nFfnKKa+pgrVRpTiHuL0JwuEtymq3W
	g+wJccVAfNPJ26WpQdJIdHmXBKkPfaZm56hdmcHbicjpVdlKRlTsGHIOwUDbGhOF7sOwyFEbexT
	AwIfuDbnISFrwex+wYvV1HXUY+hPSXQXPXIldSTrpoTRhob8t7Rq+7URJWJf9X1iibpfkdgKV2b
	keiLcXOmBCftywAOVGlwJjuYHAbD5+pjvRB/4DdtSqIydvY5x+kADS44R8uxz8+IM0XXx+Eb/fW
	fkd/uLXz/Ly0X0BiarEK6ZT7s5eUF0Cp4/rKuJxk=
X-Received: by 2002:a05:6402:1f87:b0:6c9:e94:a9e8 with SMTP id 4fb4d7f45d1cf-6d2ff4efaa0mr13603664a12.10.1798627568295;
        Wed, 30 Dec 2026 02:46:08 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm8043189a12.7.2026.12.30.02.46.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:08 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:46:02 +0000
Subject: [PATCH v10 1/9] dt-bindings: power: samsung: add google,gs101-pd
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-gs101-pd-v10-1-634993bf6c3e@linaro.org>
References: <20261230-gs101-pd-v10-0-634993bf6c3e@linaro.org>
In-Reply-To: <20261230-gs101-pd-v10-0-634993bf6c3e@linaro.org>
To: Ulf Hansson <ulfh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alexey Klimov <alexey.klimov@linaro.org>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-pm@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2

Add support for the Google GS101 version of the Exynos power domains. A
new compatible is needed because register fields have changed and
because power domain operations involve interfacing with the TrustZone
protection control on newer Exynos SoCs.

Power domains can also have a power supply linked to them, so add
optional support for that as well. It is believed that all (existing)
platforms could benefit from this, so it is not limited to
google,gs101-pd.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../devicetree/bindings/power/pd-samsung.yaml      | 37 ++++++++++++++++++++--
 1 file changed, 34 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/power/pd-samsung.yaml b/Documentation/devicetree/bindings/power/pd-samsung.yaml
index 9c2c51133457..f0f018d8602d 100644
--- a/Documentation/devicetree/bindings/power/pd-samsung.yaml
+++ b/Documentation/devicetree/bindings/power/pd-samsung.yaml
@@ -13,12 +13,10 @@ description: |+
   Exynos processors include support for multiple power domains which are used
   to gate power to one or more peripherals on the processor.
 
-allOf:
-  - $ref: power-domain.yaml#
-
 properties:
   compatible:
     enum:
+      - google,gs101-pd
       - samsung,exynos4210-pd
       - samsung,exynos5433-pd
 
@@ -33,6 +31,9 @@ properties:
     deprecated: true
     maxItems: 1
 
+  domain-supply:
+    description: domain regulator supply.
+
   label:
     description:
       Human readable string with domain name. Will be visible in userspace
@@ -44,11 +45,31 @@ properties:
   power-domains:
     maxItems: 1
 
+  samsung,dtzpc:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Phandle to the Distributed TrustZone Protection Control (DTZPC) node
+      associated with this power domain. TrustZone configuration is lost across
+      power domain off/on cycles, so EL3 firmware must be informed of the
+      associated DTZPC instance to save and restore its state.
+
 required:
   - compatible
   - "#power-domain-cells"
   - reg
 
+allOf:
+  - $ref: power-domain.yaml#
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              const: google,gs101-pd
+    then:
+      properties:
+        samsung,dtzpc: false
+
 unevaluatedProperties: false
 
 examples:
@@ -66,3 +87,13 @@ examples:
         #power-domain-cells = <0>;
         label = "MFC";
     };
+
+  - |
+    power-domain@2080 {
+        compatible = "google,gs101-pd";
+        reg = <0x2080 0x80>;
+        #power-domain-cells = <0>;
+        label = "hsi0";
+        domain-supply = <&ldo7m>;
+        samsung,dtzpc = <&dtzpc_hsi0>;
+    };

-- 
2.98.0.rc2.307.g244b56dba8-goog

