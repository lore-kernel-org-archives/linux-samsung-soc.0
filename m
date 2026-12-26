Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798304335;
	b=FbAKp31wtWWXEu/Z2V2fKoRghmox7ojS/qdDXgKFQBhmNvWlQPVVuUu1ubvO+uITutJ7
	 4O9iStQyDmHFHOWzLRs3iJ263sSyFVSaRTRw/2WJiLdZiz54kOGhcgskByThHshrkzkLq
	 TTmFC0j0XMGdaqIH6VhsJJxd/nosZQbDwOjzfh6OerSLRYry/0IZ6CcQhb525kz9nd5S6
	 IsMx5x0DSXTLgNT+/6kDwVucMR0jENVE+Xt6VLBnG3m+S6ld/PNabCmfyC8RKtKM2Jrdg
	 B+eDptBKNnJKLLjidwxrpAav+wQxHKyOy9dA1D3woTZUZDmSPtCGk6QOJAPu/B0RyDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KKfq4GCLd6HUHyFmJD4fbQID4Un01+HtqpJPHb3tBZI=;
	b=lEjOAo32C41n4RbVhKh7nMVF9c1JegYAA6Zd3or1ciJRdeqXs/Vs6NtPqVOvhl0aP1Rp
	 4zzV3LuMA0OIwmLRdiktD30YQPxh1K4T+4paQzVuuKazLlVFBPt5JexHRSrx79ZTr0vBz
	 eksC2cR8Mnbi9xAlU6Xunk+XP6l/E+eLABc6WDEMPsmTAl1ha2RCprFDxUhVlkVfqobeW
	 OgD1zknkIOTVfnYRRIUcFg9jb6ogHYE3MUuxMMexw4ckhypTG3xSpIwKGrR9kEDYh+54E
	 3ZqULUPasy3SlgYtAeFs17RdbU3UtXstKwkMiQCkY+8xQPykNXfKDoHxX904ORO+XUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fuYqBFVk;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34115606A333
	for <linux-samsung-soc@vger.kernel.org>; Sat, 26 Dec 2026 16:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34115606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fuYqBFVk
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-56070770cafso32167411cf.2
        for <linux-samsung-soc@vger.kernel.org>; Sat, 26 Dec 2026 08:58:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798304334; x=1798909134; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KKfq4GCLd6HUHyFmJD4fbQID4Un01+HtqpJPHb3tBZI=;
        b=fuYqBFVklsyrw/axyd4f/LFnKsJ15A5DgUZOLy61Df8z0Me99mUyMeYPbPwcAVWLVc
         ypwCvTum+w3KQmo7xuFGodJeplcIINgfWGMVNqhs95Tag461DsiRFJDMCRHS6p1y95HA
         sWj79dk3Akif5Yi63zUV2fQfK/6/e2LuxW+H8ANZvUX9enrSL7eALojFG7MnqFMKLVr6
         8RU7/5yaXAA4wRs0OaB9EoyvwP58v8NiKpbfhtrIMw6+1vuzjAsavS9ZTz/vheDD1UEJ
         aUhFd4jJN60Wh5Fkh49HxwRheuZE3BlwDGLVJwx90PDBqMm035EaAxceMJZMdWSQs6Nw
         kxzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798304334; x=1798909134;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KKfq4GCLd6HUHyFmJD4fbQID4Un01+HtqpJPHb3tBZI=;
        b=YYO+Kwf7SyALW2vI0HxEkEHta5MxUA3WoFtkQQ1yn1yTkHrBuyJgQqUq1rS7mXosq+
         tuSzLZunApLApYmnH73kuj1I5QG96tx4oo3w0+eEICVsh9hwhNcGDjiDrWiOhlOlzOvo
         gVBgHKAXBrKFjNydM8s8rFDNDGzINGFdvwuGdRslzyLcTiWWVZU7uXIToSid6wdOSuqm
         Jo2IdN6+WUPeWkIyLqKKyaSyHYEph3KRXO3pXdHsHAnncifhQ7D7ThoUeGN8uJwy0QvL
         6ERdhApyr4ZW6nibAdcuGyijUasA5io5A+gRUKmN10Lrik8GsyQIfylAq/9rJMWAOoxO
         SqhQ==
X-Forwarded-Encrypted: i=1; AL+hErHcQI+N8A8eYi3jLnWGbE7Z9+SzEY6QLvVtmLXQmND3cXHupHTY3zzeJo5KM/z9EHr86a30nmtCZ/P3FcY8S4N0uQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF0dBWTouW5F49/eKQkwsLS8FHr5QdvMx6sThIjQOphnnwcnKJo
	PIFsqb2SAhA2TdC3pnlnvpVZ6xBBLYfjS34aiENfNY2GBasy3nog34V3
X-Gm-Gg: AZFdTZd3/2ULDilEbnvDjMo4JpQROAof5IwmpYxJP4vupHFjDBpYp04ClU4sWqWgknV
	zEHaCBQUPd4dQHiROfMNU5B74rnerUsdt0c2RakViBGSIUjiknz2NCwEhU7y6K82Oy4BeexTU2j
	enhn5Td6UnJLpHhxCbh0LF53AYNywvfcRimVGdPM+NnxHwFVOR/NxnUkaNrdpcCj4UUIr2R1VBA
	g4uvWkeTbsLBwmxZaA4lHLHmAjOh9MouFvZLXxcKU8K8QwFquwRiFYcPq9gaDajBzcVKpWvC2zX
	B69/8lzCxONyyQQmS2/CKlhv6QVegKblvt9xUImn44Zsf7qSv26/cVrUx19jgBuXEwoRxe3Esf7
	MlzDPyZBMAUPTZltQjVUmIEQ0+mBt+0VqmW1421pmfu7oVAXobJSyNZ2IguNxf6Paw23DQlKMzt
	CvhIujV7JBHMoNgNK2gHHb1uIfjt1QEp0+zwRV7YoViSzDs1+fs6urp2+qO2jVrPIMoOrsc19ub
	PmNNh15dWBlStMJpsZi1c6xT5g5W/Wfsi0zZCD8/gwxMne3PE+PN0k/j+X0iHtbgftKppq+IG8O
	U+nm2tp/iEksUKICr8aoRQK7sGZkgLbXdMJGyYsv3ssr0snx9s2cWIzTyzN02flHzLeIj/HdPK1
	QJ/y8q3InSA7vzCPEVb5asW9718dd1PQwsrbPUZm3pmrxHy/37QBm5fQsvl8Pbd58Z88CW1HbHU
	KbQ/vFFNnMAG8uqj0eqarqZJPIdzrutkeIszQaejnFBTkrvvThbH6hOg==
X-Received: by 2002:a05:622a:492:b0:560:2144:8d6d with SMTP id d75a77b69052e-5608f4a2cd0mr207196811cf.75.1798304334182;
        Sat, 26 Dec 2026 08:58:54 -0800 (PST)
Received: from cachyos-mpg-x870e.home (bras-base-toroon0418w-grc-06-70-50-140-205.dsl.bell.ca. [70.50.140.205])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264c9049a1sm113383736d6.31.2026.12.26.08.58.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:58:53 -0800 (PST)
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
Subject: [PATCH 2/5] dt-bindings: pinctrl: samsung: Add zuma and zumapro wakeup-eint
Date: Sat, 26 Dec 2026 11:58:38 -0500
Message-ID: <20261226165841.95848-3-trijalsaha2012@gmail.com>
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

Like on gs101, more than one pin controller of zumapro has external wakeup
interrupts. Unlike on gs101, only two of the wakeup mask registers can be
written, so add a dedicated compatible for it.

The wakeup interrupts of zuma have the same numbers, so add a compatible
for it that falls back to the one of zumapro.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml  | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml
index d5200b04a1dd..008981a4ce77 100644
--- a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml
@@ -48,6 +48,7 @@ properties:
       - items:
           - enum:
               - google,gs101-wakeup-eint
+              - google,zumapro-wakeup-eint
               - samsung,exynos2200-wakeup-eint
               - samsung,exynos5515-wakeup-eint
               - samsung,exynos9610-wakeup-eint
@@ -56,6 +57,11 @@ properties:
               - samsung,exynosautov9-wakeup-eint
           - const: samsung,exynos850-wakeup-eint
           - const: samsung,exynos7-wakeup-eint
+      - items:
+          - const: google,zuma-wakeup-eint
+          - const: google,zumapro-wakeup-eint
+          - const: samsung,exynos850-wakeup-eint
+          - const: samsung,exynos7-wakeup-eint
 
   interrupts:
     description:
-- 
2.98.0

