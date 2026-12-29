Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575821;
	b=nHGTf7k7E3EK1T+8vaB1c052LeiyGQiaM8XAcA8PgJJ1sGMLOAVJJSyxYeEj5pTWkyRF
	 6MJ3QXuJtHIG9V+QV/0XzNX7SEjSFhmNbmsABOydR1ogfaUQvKUAIi9N8I1b1DCkSjG04
	 wrC9GoU2N9llZbISXiQHCMIDr4+mjqQbaHczijUQnan74bOpIfGmfNj5u3P0tEhHqtBFR
	 XnAEvLGhMEVJuv1pTY3MtQ4ghpy2VlInWfcyghkTAyvDLvwNfTuFgJ3+CM/JjUOVXBtOe
	 ZbX/++dQKFIepkUGao8pgdpLxDgLeTcAh+/LLHaXMvIXLxAjHuwO/Umbqc/g4M8Ov3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J8sNRjNYNnu2iIeMJtSjWalWuSCkhOLiZeY9nx8117Q=;
	b=BcPfgkvfi0ZQJSkth8V1umde77xl6PJCZ44GtY687dImHeqJ/SKwITDxn5ROYJAEyH+H
	 dhwky6xy8WzT3/UPpo9VgWmxUo8VsDXoPspuhdmXWLAecFGsKPxM/H/jrNCOW4ocQY3PS
	 oxcb4Gk/IbYQCdTIg2VQX5R+HrrKFu0COzukUBSvW/GuVz3vnskYySNrBxUbO9L14kijg
	 v3Oh4QYOO+DCm8yZBbCidRD2pQ2TTuDRMqnWt+77UosZjm62Y8WjidV0jJS4MkFTiOrzb
	 O18y0Xzn/ARKGmcZOROkW2zkO1o/9qy7fErhpeKY4dnXWgCQqrcnVLm0Vj3GeLESdhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EVc7WLWK;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF95760A2615
	for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 20:23:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF95760A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EVc7WLWK
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-56074c14164so77659851cf.0
        for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 12:23:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575820; x=1799180620; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J8sNRjNYNnu2iIeMJtSjWalWuSCkhOLiZeY9nx8117Q=;
        b=EVc7WLWKjW5YECWRRmZJ5BRy+bX37cENKZO6PHJmj4Y2a7nDwaAKe5sZtSwBNayH73
         cP6cJE811W0xo771TrjV28yr89MtdBvJoSWYi3+MMqTosL1EKy6RPfH7dwnbF5qeafMW
         n8BTD6KqrDrklbVcv15eawMdk6w1MZvY+q7bhLZWbHQsWAStjRyVoYgGZgQa0WJJNMzg
         2HwyK/Jr8s9BNBq1z6PLinLYjFZWX3LsrzNf994zUNVjvkzKzyni+tOLXkioGe0CRSTm
         UG7q7xo5R05of5QdH0k8OvAn2Y9CQ8Bk/4okvsOGxfiJE1m8+l5ZKmN4eBB4v5fv+Fk5
         Br6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575820; x=1799180620;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J8sNRjNYNnu2iIeMJtSjWalWuSCkhOLiZeY9nx8117Q=;
        b=eVTWgcUh0qyvsxd+6tGPNgMMD1Fbeab2FYLotduhdol2F3JlzaQ8CwN90VPU4DhSy3
         FHn8blsdb7n02vy6zfiJVRJzFxlykPuItXnN8wWqKhOaLErOaVzmOkUIn7uen9Mqu5xz
         OvGOKe9dZ4yJpoOS3mWQoQIu6hgMJFG1TsQAzmLLgKknVOr+pbUmlnSEfgYtubquDAlD
         vwSr23SPeUqErULZ91XaLiqVQYxn9FeRjRBhufpcWE1HZWYPPSZPjUOaGhVWkImvZ1Nt
         QPjxoD4v95flfYm5tgiHN1as3GyI9hgKTbw9RxEASVdGhTmgSGN4ehy2Zs1ahkWSF3l0
         q7yQ==
X-Forwarded-Encrypted: i=1; AL+hErF+l5YqhEbo2idaF1PYVMAvHXLldYtgOF9E27K3VvVXgyYytHxgj8y5Z19+BzUv30pe2LvST6VFHAUNwit173X0Sw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFsaGVw/ww7XdF02v7mVJLoS19hnqaha4oFBUrGvtMHbXc37TYq
	QlXZO822k80bgHIDxMVLGuwt6zLZV6BCTH9OvwQmDp/6yYePZIwcUWjR
X-Gm-Gg: AZFdTZeeDAgc4POAtmD/rT1BaDmVqjajqvse+2aRZ2Q4d4pgOGR6wdLGQ/yyE1rfvjt
	s2gc/aYJPoyVTgHuf6kJuyxonhPdowraGVMS31om6qxLP0jA4OxJRlmNOyVICQgEXwgbaHz8uXw
	a+OvzF2q+eG0ooJzlokcgiIZ95lQb2FN9OIgBRxClC3/j+WKPjdp/Lnu673ZScIVGsDcEGM5iIv
	wGbvIpZodnlEmQbjagpLNY+O0I08YSuWSA9+xA9vWmpnM8YK0WO6kaNBWYf1JGT9sXQ5cHbG8k+
	/0cyMnjz8ZJIDDZR9nhB5VuWER1Wc5f+JXROLLGonwb927bXX2sqQuS52bGE0rr2wT9x91SEfn9
	SRg5C6sVLOJUD9yza8wSnDED73TpeetdqHANlPImE+ZA2inJRnM9tKurq0o3tRjZIICO/Vn0/ZD
	lFdDEye2b7GqCfxhFuDT3OKTOHfOU6hLU1rc5Bd5gQ9oxaMMWruEkbDinPix3dDaHgr6JcO81dH
	jyJmXzvlWjQJ6T3qlIqL7pKNTRZrrRIxWLxLHZDJ3Gzv7i9RIm/FvssYywUoUadvVqZHK+LfCKu
	syYTkIfEov259xVhZ72MUucGZnjlKtjoUCWkKF3j2J1k7/jySf/p9+bUpTuSRDfFNSmihkx+I5b
	x2S3NwkxMUO2pWJIGbh3wBNn/PI7Hznm18uykl0lJj4fkoSTQQKU/skZ5MW064HFkoCQG2J+g3a
	O97/o+kQ==
X-Received: by 2002:ac8:5d09:0:b0:560:7d48:a58b with SMTP id d75a77b69052e-5608f3d4bd3mr434538301cf.4.1798575819875;
        Tue, 29 Dec 2026 12:23:39 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:39 -0800 (PST)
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
Subject: [PATCH 05/12] dt-bindings: arm: google: Add the Pixel 9 family
Date: Tue, 29 Dec 2026 15:19:48 -0500
Message-ID: <20261229201955.731569-6-trijalsaha2012@gmail.com>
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

Document the five Pixel 9 boards that use Google Tensor G4 (GS401). The
bootloader requires an empty ect node, as it does for the gs101 boards.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../devicetree/bindings/arm/google.yaml       | 22 +++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/google.yaml b/Documentation/devicetree/bindings/arm/google.yaml
index b5977e20f393..080790830e5f 100644
--- a/Documentation/devicetree/bindings/arm/google.yaml
+++ b/Documentation/devicetree/bindings/arm/google.yaml
@@ -13,9 +13,8 @@ description: |
   ARM platforms using SoCs designed by Google branded "Tensor" used in Pixel
   devices.
 
-  Currently upstream this is devices using gs101 SoC which is found in Pixel
-  6, Pixel 6 Pro and Pixel 6a and Laguna SoC canonically referred to as lga
-  found in Pixel 10, Pixel 10 Pro and Pixel 10 Pro XL.
+  The supported SoC families are gs101 (Tensor G1), gs401 (Tensor G4) and
+  lga, also known as Laguna (Tensor G5).
 
 properties:
   $nodename:
@@ -30,6 +29,19 @@ properties:
               - google,gs101-raven
           - const: google,gs101
 
+      # Google Tensor G4 AKA gs401 SoC and boards
+      - description:
+          Google Pixel 9, 9 Pro, 9 Pro XL, 9 Pro Fold, 9a (Tokay, Caiman,
+          Komodo, Comet, Tegu).
+        items:
+          - enum:
+              - google,gs401-caiman
+              - google,gs401-comet
+              - google,gs401-komodo
+              - google,gs401-tegu
+              - google,gs401-tokay
+          - const: google,gs401
+
       # Google Tensor G5 AKA lga (laguna) SoC and boards
       - description:
           Google Pixel 10, 10 Pro, 10 Pro XL (Frankel, Blazer,
@@ -53,7 +65,9 @@ allOf:
       properties:
         compatible:
           contains:
-            const: google,gs101
+            enum:
+              - google,gs101
+              - google,gs401
     then:
       required:
         - ect
-- 
2.98.0

