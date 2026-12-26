Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798304333;
	b=p7AegDW/7Hh9njp2+ItpMlDyf4xuGWkBFc/C58+JVdGVCgyi2Bh13/KcS1/PQ7qQ+lgU
	 XYNk5ifYa5IoKdrSsK4oIV0JmsN8Jj9qNndJMPYx1Tgk2NOInSHVpepiO7fDQQ1YClhAo
	 mN09mt94P9TsuKOW9fwxq3hCcDGOPZ9BQXCAmI2jENjM/hEk66uKJ/be1jHYrLz9u2+9B
	 C49POc0uoIYbQz1JcCjRG7sE3p+V5tz+MnUDF68MuwQWTf7Yv2SlVdhczYjCh8bCtd2Lp
	 +tEgkfIDTWIyhxxVJ2M1ttyI/7JfrLH9W90qnkOGOZ4sIyc/NIaNDz45DK31t5z76gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ag29rOB30ETcNNJlIQANcrm8VfgMDFePsmnGu6ZEWjo=;
	b=GD0rGZeBt7ek/9bkUWdPeYMY6nn5XnylxrkxAr86VD6sVTeWLmJ4rOClhkWWeuTuHqyh
	 1cg+1sN5ZzZiJyCAr+ehTXtr7PZwJOXvHbbnyPJIfW4CZNK5ykbQu+ZzJra+lbkpMX1jr
	 Jee8hYSoZ8vNy3amfiDVHR7gtlRaOg2m+LBjXMgz0nM19rGoo26HNveYYDObzlINhNWsZ
	 UKWll9o4fHnltLY9qKxoqyBuTmVBsOCbROxLRGifZ2PJgtoaZp+vu8ZZSdABWhbmQJ2F2
	 fiMX5ahPWS+anQO9G5jiJVGkA01FTF9kgbc6lKVk3B9Z59Kw3NQnaiDsJGa6kaEeQEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ka2BS35B;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8762F606A334
	for <linux-samsung-soc@vger.kernel.org>; Sat, 26 Dec 2026 16:58:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8762F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ka2BS35B
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94c95320a9fso597029585a.3
        for <linux-samsung-soc@vger.kernel.org>; Sat, 26 Dec 2026 08:58:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798304332; x=1798909132; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ag29rOB30ETcNNJlIQANcrm8VfgMDFePsmnGu6ZEWjo=;
        b=Ka2BS35B+CKSiTybPMDP6xJpGpHj8tAHBkhiZ7fVGA/AHEXG9L0CNxZ505KDYshOaq
         4XbOFSS4IENyNMuvVOKpbaV4tH467mqu3mknwjoGi3vXJmvZJd37/u0O+pFfwGPcMp5C
         lHlZFuNag/ZEKpnVlgwAUCvu3lvZ5sqs1zBNHorQQO9SEz2yJuBrrG2L1JJOsd+nDraK
         +9xCxi3Iyo7VklUs6SgJnrCemnAJy4A+KvnCsynk6+p/V7NRo+SLl7bSFXZS3xicRhEy
         GSm5UWqQl7nWftlWe5NxfxJ79w1Rk25sjGZqEFMdvNNM3KLN30VYpVb96XQGHtAGr+tV
         GSKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798304332; x=1798909132;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ag29rOB30ETcNNJlIQANcrm8VfgMDFePsmnGu6ZEWjo=;
        b=KBEtEJvdbYAwC9WAUqQ50sQKU/AkTWSG4wqqSMAo7/y2NFe9fhH8DcHI/rTGii++4Q
         RZZx8B0TncqmNcPJ8rm1FPGxncRBjbBWw5birsbRcO2y44m6WlxJSonCNpIqMXZdEzvE
         3EDf+RuWA/CMFnw6VrmOLiGpx+8BpeV0wQd4x5QiUrorIeXy4BP7dQ9Qsp/Om09WST+S
         O03xadP35lB257bY9jG81ElmfEDYzgDPVqf4OhRQ6XNXnAWtgWoMmtZduwEQLhHiLd94
         TQ/IdiygeKsnAckIHOWidD/JP7Z1JwC/uQePgiuZYWLkYYJhttEuWYfnu3fcurljo8XA
         kPRQ==
X-Forwarded-Encrypted: i=1; AL+hErEIMX3cLkjn2oPuCUelda1vZbTRGsbWMYrv7/gKewM0jqHMsHSVhHTzqqWq8mdchuvbm6CPWrh30CRL4plpa1aiTg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGPR5B1XOWMG16SrFN+DiQLxHMCg6Hcl8m8rGNcgwM1JCT0y98E
	Onks7AzZX37LJ6LfKbJNNtwxkK6KdEm9bBZ0HPUxQt9qYBgmwwmvACKL
X-Gm-Gg: AZFdTZdQGC6jyfAPOpyP5AfDefjpT9suyMIAdUGP+geblad5reY4JVD2lIqDEGWtxrT
	xCDfys6pNvDP1EUoCjMD2v+vUyoGLI49k4Umq9TQNUkU54j0QuLL6rQQZO9ICotkbexWnAWml6R
	ukNTd9uW0qLqOq1ym9hsIO0bxvhNpZ9OiDP6FhBUEsJ8zCy8g9bQodsztwKK7/vU1ucA3nBOlLj
	8leKi6PWGkd+h7Kk5gmjwt8bCSHYfvyMKuQ4tocC58nM1nJEYYItWmlzsI5v6zkfPZA7jTh12D6
	G2Cv5N9LEDZz3tBHxGTRNh2Jlz3kJtonYm4d8Z0CNS7M5Ry/otLFgpVSajv7a4s0fnRss8DUq3B
	0FYjgvKRN3HEZHEcQUnsGfpvKXuMpyFQeS4MFs8ch4ke7eursmrwJaPA/ZNZtyR29l4lLi9OcBQ
	2OwPU3YQY0NH+/0CQGOvzcGvmVwDkMFmmnqVgdimTg2tOjskvA4x8wqyKiNcmGUSuPLArIb5lk4
	TI8xmrIZJKHgIkQp5RQNtXzNTeycUmNDL9Gy1j9lXhUSRrhDMjFd0l7jgeiMTIq0uBlp2GB6y1z
	gzRm14QQ9up8jeF7DNNpTFV7MkmFnh6xZ0mTHjtlgBbwF8EA77WcdLGruioOssV+QDI+yt1vYq7
	6VU8Za9TbWp10+nc2jOYfoHtZh5Vhqwmj4uCXU0pW9i76NtWR8qT207OEUv3Tk4sOywfE20YhP9
	r5SlSsjyoGgjgZXygaQQYKMWL7rJC0q40Vy/0qJxIOsNofxbmDi9YcYBr+kx4mn4NiZhKkOCccv
	ws=
X-Received: by 2002:a05:620a:298d:b0:952:e017:382c with SMTP id af79cd13be357-9562a7bddd8mr2726463085a.26.1798304332597;
        Sat, 26 Dec 2026 08:58:52 -0800 (PST)
Received: from cachyos-mpg-x870e.home (bras-base-toroon0418w-grc-06-70-50-140-205.dsl.bell.ca. [70.50.140.205])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264c9049a1sm113383736d6.31.2026.12.26.08.58.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:58:52 -0800 (PST)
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
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/5] dt-bindings: pinctrl: samsung: Add zuma and zumapro pinctrl compatibles
Date: Sat, 26 Dec 2026 11:58:37 -0500
Message-ID: <20261226165841.95848-2-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226165841.95848-1-trijalsaha2012@gmail.com>
References: <20261226165841.95848-1-trijalsaha2012@gmail.com>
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

Add the "google,zumapro-pinctrl" compatible to the dt-schema bindings
documentation. Like on gs101, the registers are only accessible while the
bus clock runs, so the clock is required.

The pin controllers of zuma (Google Tensor G3) have the same banks, so add
"google,zuma-pinctrl" with the one of zumapro as the fallback.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../bindings/pinctrl/samsung,pinctrl.yaml     | 64 ++++++++++---------
 1 file changed, 35 insertions(+), 29 deletions(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml
index 7e49ca7b560a..b2c2587d5971 100644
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
+          - google,zumapro-pinctrl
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
+          - const: google,zuma-pinctrl
+          - const: google,zumapro-pinctrl
 
   interrupts:
     description:
@@ -140,6 +145,7 @@ allOf:
           contains:
             enum:
               - google,gs101-pinctrl
+              - google,zumapro-pinctrl
               - samsung,exynos8890-pinctrl
     then:
       required:

base-commit: d795f062a8d693600b8bda45ad820ac39ef2b9e9
-- 
2.98.0

