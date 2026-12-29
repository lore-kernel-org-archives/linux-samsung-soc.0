Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575812;
	b=vMy2NUMlpjZLZac1rS4GDCvauUZDSk9PgbvfyO9CfRP+sitSadyzMcsrHWAn6pbfeXsf
	 ptr5u6prxTSqn4HBvkXEhooNXMi0h6IBVt1KLVgxzyOVJC1agXRp9BxIQWY4sLaIP3Seu
	 IzCPgaaDPQvm9whbumJlZwRQN7g89U8qYaFxFdJBxq4qm6gvG6+MkPfNsiHnnhs8RmsfN
	 m2A8VYA8LWc0FYRC5EPt5s02tsg6YFOs/NBBx3vSDMCNFZgLbmECQ7TV4jRocqOUwDFBH
	 U/mJ0xobsIqx8bgyqWOUzY4ShCvlJl4fHhsxwZetne5ybRbLIVbHuWh37O5toHKxzTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ir5r2uSmJ7ZX3HzHdK51OyXjS+aVGRRTG6/PxwsylPM=;
	b=ZvRe1anYaoSv82Hyf7PEC5dtfK/g+3B/8YInYRFxyxTUyTGAkzVKX8D5guIvuN+LCHn7
	 5+qekDUbJaolHZGEUkxGKZ/HBAZ47/nguUqIbeEdSaQ1mH+hXSrCWq1Wd/XpTU82Idje2
	 BerFvsoqVE7y4mDGVYruRoQ9B4M5/WibDa06fqW+MyoTDKQyyPT7ekBR3r/uO054bLwqA
	 Pl8QYuT8zJbTwFScbwSYebaDtvMNFNCLsdy0gwVVoEBY7uDdozOO8WJAADDQEDcY2DFhF
	 2z/srQcd0r08uzVzcSeBoD88+HSSi25jjCcKL9h0Mp9To55hgjqb2X7H1cAhSxCuPhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m1iUlu74;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E43B9606A697
	for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 20:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E43B9606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m1iUlu74
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-56075a8ef5cso67332041cf.2
        for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 12:23:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575811; x=1799180611; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ir5r2uSmJ7ZX3HzHdK51OyXjS+aVGRRTG6/PxwsylPM=;
        b=m1iUlu74DqXY+ReA0cXYXqbh4urJUeIhdCA7rkiYjFvBKkQuS9oleXMcBFFl710wrS
         yIEzHP9/Jqb4Up5MxObSX0Cxa1JosNgiSb9otTXDoxu4NtaiRzDh5FathLXCCsqv67B/
         Th8PROhCLqRSasbcI0KVxJW37U1ctsg5+My/DZjfOU+YzO4CHu12xjGuc7v/1UMZm/zN
         0hrAjdiutoxiBinzQo+Skkuhzl+jQ+w2Df6ffawQ3MOIHWmqbwQR/bLtsPb5Dx2aTHpD
         SOLgkzLs8XAGVh5oiWSMLIZkvHw1Byqiaw+KWH/SaGN1qcQ91IHn349vJW0Cl7Ne8D3W
         Stfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575811; x=1799180611;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ir5r2uSmJ7ZX3HzHdK51OyXjS+aVGRRTG6/PxwsylPM=;
        b=IvyR1cpFVrLGkcHIUDpC12sxXgq0jByzovcHE9UNuuD7rB2XLwEu45Zlc2+xEGM+z2
         NM9g7GR1Wcw8Sa949UNFufMz5yReE//85iTrWDLVoiPAuQigMkx/lMdaa05bkobXrfOw
         ikIhtjX7iJMtfxAbvP1LUHOclsckXIHSBvvWNCj009vAucy07dgRZLNJEGPk83La5zSQ
         Th9BGHmWJh4v/58zxzTG02Oub1MnsdPW39dMcn747Ug0KMSZtLRhxPzSycPV+czpKJi4
         nqshgv00t8X3sIg38kKfI59yYaq0NB8PQQfwSGhqZ48a6TTS1n0o1xpCtFywswRFEigl
         +zTw==
X-Forwarded-Encrypted: i=1; AL+hErFw13UHBnasLS0qeabue6WEh/sGXpOVEOpn3t4FkZcuIhp5OEgX/BgT0xpifXjHmZXYc6oRBh0RqgS2g2wIQOuQnA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGjGXOaleAJKT5/silXgqneIAzCQ18y2AgvngGVIX+hpU/QSjnQ
	lC1JpXriCcCjgqiuHBynP28/BQYBgn6UGg3T0t/qSOWdCLQlr9vvDZKE
X-Gm-Gg: AZFdTZfaRYbwx2zAm9zO3fzE204D+spz62puHEicjWqQPL+XKYamFvldnv35ay2lGpL
	ppABhEG2+90GOPYiUXGAzuLIaiULFVc5c1+Q0ANwh/i3HRcCpvPC4eMm1Iv+bNBbvV2Fd1T/8rs
	fuva/Yl87K4IZcF+uMJqwiFQF5IlD+F4LTXXMm5jH+4Op5eHr86o9gatSfsMym30Qk9oktWqfRd
	21epZ+wZjrq1ve43Du07stzWzaq/8VZz0oAob96ftv4zMPrBCaCJNt9WFdntUOSZLWR2ap1gAKM
	tgE6zmuSLHaPup8hsArX/pb3UI7Ztlbq0nXijOTCUQZgy1cxBOZvNnmZQz13DMBq2M4jbOsPyJs
	Maohca/G4b6sTRTzwCrDhOTyJInI9IR1XNDwCtJYcMj7kfwqPawugkLQ2w6oL212jAMVmQonZRY
	2wqZz6CpkedSUSY85ha4P/V6+DsZ+KpY1cGJ4c1D+Xnu2ZP53BcNxGmfeuT1AUURJ3polu9agoV
	Yfq2m9Yl4/xFYXWz8DpgMDWda2/p/OQQdIZGGTTpwhX32QNqOHjD9oXplOXLbW7xlg1N/lXFDKt
	qCWmnZw/xTug5G0cpkBbRpAuINrcuWoJXW4kFZoVtor3f0cchg9Xbg6WpicKhIM8eqx1pOlKYTq
	oFDP+ZER43029LlpQSd+b6qb+Qf153V6kGDwTtrkHfDwOWI5ekDreTDEwXai+
X-Received: by 2002:a05:622a:1654:b0:55d:3721:872c with SMTP id d75a77b69052e-5608f50605fmr445885341cf.72.1798575810726;
        Tue, 29 Dec 2026 12:23:30 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:30 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	Arjun Talekar <arjun22talekar@gmail.com>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 01/12] dt-bindings: soc: samsung: exynos-pmu: Add gs301 and gs401
Date: Tue, 29 Dec 2026 15:19:44 -0500
Message-ID: <20261229201955.731569-2-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229201955.731569-1-trijalsaha2012@gmail.com>
References: <20261229201955.731569-1-trijalsaha2012@gmail.com>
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

Google Tensor G3 (GS301) and Google Tensor G4 (GS401) share the PMU
interface and the register layout, so gs401 uses gs301 as the fallback.
Firmware handles the writes, as on gs101, but some register offsets differ
from gs101.

Allow the same reboot modes as on gs101. The new PMUs do not have the
google,pmu-intr-gen-syscon phandle, which is only required on gs101.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../devicetree/bindings/soc/samsung/exynos-pmu.yaml   | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml b/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
index 5bd39876e3b3..3e51812d123a 100644
--- a/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
+++ b/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
@@ -14,6 +14,10 @@ properties:
     oneOf:
       - enum:
           - google,gs101-pmu
+          - google,gs301-pmu
+      - items:
+          - const: google,gs401-pmu
+          - const: google,gs301-pmu
       - items:
           - enum:
               - samsung,exynos3250-pmu
@@ -196,6 +200,7 @@ allOf:
           contains:
             enum:
               - google,gs101-pmu
+              - google,gs301-pmu
     then:
       properties:
         reboot-mode:
@@ -204,6 +209,12 @@ allOf:
             # part of lookahead group to work, instead of trailing outside of ().
             "^mode-(?!(bootloader$|charge$|dm-verity-device-corrupted$|fastboot$|reboot-ab-update$|recovery$)|rescue$|shutdown-thermal$|shutdown-thermal-battery$)": false
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: google,gs101-pmu
+    then:
       required:
         - google,pmu-intr-gen-syscon
     else:
-- 
2.98.0

