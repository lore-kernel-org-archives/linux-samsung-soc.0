Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575993;
	b=SC9qCy1IxMCXuzWLYxngGUzmk7Zy4UrrkmgweXwu2Vl2y6q+27ZKbI3mzvHHN+F+onjR
	 MurYCkYtFRob5tgkzryIEoeKVcqijGcZZsLDQv2ZkuD3S88fw5aR+MPsNYYGaDX6Xppd/
	 N4j2+W8db7S14NUvxjh2JO9grjqhnvnLisYAZWcc3A8r36vEevvAY1az134EsEsd65O0j
	 uT3wNs3FCgqPBO6kNEVRu+Vee5K0NmgfT2mSJJkXpgmgSkOD5bz2Tklba01l7N9+E6m+g
	 VrrGnk3LFnOvQV3EYnrfsiWdpLU1COWAbFqJTfzjVOXSS0z3pmr3+TZstTyIQVLlYvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8tg2JOKzsPfttWd+9k5oRFM14j6w++h/2U6njQvliQA=;
	b=GyX4BMlHZJzUczHc+sAHX5XpuFVc/HdqgRJrtAQfuNJ1ZH4XSPo4ATHsCqDioMv3T/zG
	 B3TO1lv9tUjoclnxCivwLwxaPIrFAjG0gYFkmH2szUT+iq/ISab3rsqLUoLdBhnOARHtm
	 coDrVVH8xoENgH7AxMG/m//xhIwuxuwE6KnG/WTMzAe+CK1p74tCj4BLOWpwQZ3qJI9Wj
	 I5ARbxK2fSn+ZDR82XE4lF5210F71zjZ938/yQeg2vYQwTfbLJpCJSvxAPS2p2ewpHI+g
	 ioL/mnR7Fb9OX+RXqKIRw3W44wTHm9af5wneE5GIhgcuYBDIghJwm7UNYOK6uMluqtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dIneRKNr;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A437606A690
	for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 20:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A437606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dIneRKNr
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-924840cd914so55518526d6.3
        for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 12:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575992; x=1799180792; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8tg2JOKzsPfttWd+9k5oRFM14j6w++h/2U6njQvliQA=;
        b=dIneRKNrMDeDCYBpFf0zNNrFXA5hDggMDCQZUmPXQfQ/17km1p+e/rnsDaipa7eepn
         2koHEVYy3ZTzIWg6uGqBnXIu4PwR/u9cYpuI9NanKIHCIXdXlwU5CGCryoWygyBd0v/9
         d2oq/N+uOaIqCa4Ency3rnPJtWcjkcTk0FDC/9e26fY4pu+L3HrRqBjrsLruUlxMd4kZ
         Q9Z+RlnaOYAQW6I+CNRgpzmPbyOa+DmWlYmM0d3LDYbl9RszRSvx452Ql60WML2Zj2Nc
         au1bVZAGwinyquwjW8XSpNT71dzUL5S0w+tGUzpQvClYln+nIbOhW4iiTKj61iaBOvS9
         fQ8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575992; x=1799180792;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8tg2JOKzsPfttWd+9k5oRFM14j6w++h/2U6njQvliQA=;
        b=XJf2fq5Z3VhZQIlCDvwdBVM0mjY04ResEKHywFmsj77FVbP/+jfJpqvOzE+9QnP4Gc
         LIyhNvfVm+TOsYweo+MkgJVH3HaC/YT+i2vCnNIJHW64KD89iNrUAxClnXKokia3JmN0
         GZ24dlR03kDmilnzwrqq3QjQlcaLJOFFjsxKLiQoiNddmZ6hf/7qrRm2oROwVIn1Z0+u
         MdW6vMXEQG2Y4FSj5aVMRRLkP5yZNAYRBM18l9Gx7i8BYXbZh430WmJ0wqjrxpX8M/1h
         YjMsPlFjdvmGrW+Xq4h1O9IIfgGJEswkLwswrIAjD7VdrU/xOjLXMkTWI6he0x9g+pUE
         pQUA==
X-Forwarded-Encrypted: i=1; AL+hErEksV565HZLm9UWAapQuwQ4sx3FKE7HZKDQ2Xdxv17+XBnjLNqG9pFSLFxd5T0iCe9Id86MdJM2wFiWcKPHLJj2hg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFSzBAVZP+yeG6p/7X/gNV4mr48eOjy4Zvj8I88ir4ZuFq//ULj
	HWbT6V41l3XB7yZ+OnowknXbcl5tFqwwxbJrYlGgsWO6fv3fmedw/O8m
X-Gm-Gg: AZFdTZdiLsaiA2sKyUhnbSlwMNdh2GQgEqSqXlMeuRf6GJnv9oKbz1jlOjPvu6DnNbW
	Pg4VWbX6ldDXK1+1DH+QIu0qg/Q5s4W7h4CSSNW0kae9XFkk4wC9nCxPUF6c9osnvxkRH259EVx
	UQoY+1uf51+qBM/uwFj5oeNupbo0P1O3iat9eIjU0qpCeGmprJQqAQld8uv0rVy24eB93OsPaXj
	gDrXHjyrvNi/C0WXNKEJiafJD/cng8zmsGIYrxv32Q3Dnk5zfYVEXafDwHR5DRM8YcgI+rEbFpf
	WlSrMFr23hdlT1osqJYPoLhM1OlNjxBPgJhsWDBR8neSDFYGH/eZ0lB1jJN26P++zrTIpSS4Boh
	Q7RGxTqcannUio/CVRNMUqpG1G0YUpphweOnyFJIrHGfEjuj0fTg1r4RgB7j1EubTYVj9vIghEL
	QdAeUJFK0SNbThnQcLfMku6LNGzfBGFDftAsdFugO0O+kU6R0QsRphXnyHG5TVjmlkjA525dUe4
	sBgZfU15zH+M7OmWlXk/AYwERU/kWFV0YqtVhEDj1e2q7aYGm34DAp3y/p3wQEtz1BNXvuflzgj
	j3lOO312B6lUTh1JNZ1k8vXJDKyr69oi+0T7KnT8RhFU+A5RZGaUANfQPZ636hSvIkFN3gFwIuh
	8Cded0mo9l7MA3YNi5hgyz16xqbXeU3fey2/Ufdp7vcDR6IB7w2lk7Gsp/Vbx
X-Received: by 2002:a05:6214:234f:b0:926:6023:3350 with SMTP id 6a1803df08f44-926602336e3mr275722616d6.43.1798575992122;
        Tue, 29 Dec 2026 12:26:32 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f87sm268036966d6.8.2026.12.29.12.26.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:26:31 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Tomasz Figa <tomasz.figa@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/6] dt-bindings: pinctrl: samsung: Add gs301 and gs401 pinctrl compatibles
Date: Tue, 29 Dec 2026 15:26:22 -0500
Message-ID: <20261229202627.735341-2-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229202627.735341-1-trijalsaha2012@gmail.com>
References: <20261229202627.735341-1-trijalsaha2012@gmail.com>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add the "google,gs301-pinctrl" compatible for Google Tensor G3 (GS301) to
the dt-schema bindings documentation. Like on gs101, the registers are only
accessible while the bus clock runs, so the clock is required.

The pin controllers of Google Tensor G4 (GS401) have the same banks, so add
"google,gs401-pinctrl" with "google,gs301-pinctrl" as the fallback.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../bindings/pinctrl/samsung,pinctrl.yaml     | 64 ++++++++++---------
 1 file changed, 35 insertions(+), 29 deletions(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml
index 7e49ca7b560a..af82bdeea5d3 100644
--- a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml
@@ -34,35 +34,40 @@ properties:
     pattern: "^pinctrl(@.*)?"
 
   compatible:
-    enum:
-      - axis,artpec8-pinctrl
-      - axis,artpec9-pinctrl
-      - google,gs101-pinctrl
-      - samsung,s3c64xx-pinctrl
-      - samsung,s5pv210-pinctrl
-      - samsung,exynos2200-pinctrl
-      - samsung,exynos3250-pinctrl
-      - samsung,exynos4210-pinctrl
-      - samsung,exynos4x12-pinctrl
-      - samsung,exynos5250-pinctrl
-      - samsung,exynos5260-pinctrl
-      - samsung,exynos5410-pinctrl
-      - samsung,exynos5420-pinctrl
-      - samsung,exynos5433-pinctrl
-      - samsung,exynos5515-pinctrl
-      - samsung,exynos7-pinctrl
-      - samsung,exynos7870-pinctrl
-      - samsung,exynos7885-pinctrl
-      - samsung,exynos850-pinctrl
-      - samsung,exynos8855-pinctrl
-      - samsung,exynos8890-pinctrl
-      - samsung,exynos8895-pinctrl
-      - samsung,exynos9610-pinctrl
-      - samsung,exynos9810-pinctrl
-      - samsung,exynos990-pinctrl
-      - samsung,exynosautov9-pinctrl
-      - samsung,exynosautov920-pinctrl
-      - tesla,fsd-pinctrl
+    oneOf:
+      - enum:
+          - axis,artpec8-pinctrl
+          - axis,artpec9-pinctrl
+          - google,gs101-pinctrl
+          - google,gs301-pinctrl
+          - samsung,s3c64xx-pinctrl
+          - samsung,s5pv210-pinctrl
+          - samsung,exynos2200-pinctrl
+          - samsung,exynos3250-pinctrl
+          - samsung,exynos4210-pinctrl
+          - samsung,exynos4x12-pinctrl
+          - samsung,exynos5250-pinctrl
+          - samsung,exynos5260-pinctrl
+          - samsung,exynos5410-pinctrl
+          - samsung,exynos5420-pinctrl
+          - samsung,exynos5433-pinctrl
+          - samsung,exynos5515-pinctrl
+          - samsung,exynos7-pinctrl
+          - samsung,exynos7870-pinctrl
+          - samsung,exynos7885-pinctrl
+          - samsung,exynos850-pinctrl
+          - samsung,exynos8855-pinctrl
+          - samsung,exynos8890-pinctrl
+          - samsung,exynos8895-pinctrl
+          - samsung,exynos9610-pinctrl
+          - samsung,exynos9810-pinctrl
+          - samsung,exynos990-pinctrl
+          - samsung,exynosautov9-pinctrl
+          - samsung,exynosautov920-pinctrl
+          - tesla,fsd-pinctrl
+      - items:
+          - const: google,gs401-pinctrl
+          - const: google,gs301-pinctrl
 
   interrupts:
     description:
@@ -140,6 +145,7 @@ allOf:
           contains:
             enum:
               - google,gs101-pinctrl
+              - google,gs301-pinctrl
               - samsung,exynos8890-pinctrl
     then:
       required:
-- 
2.98.0

