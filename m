Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=81.180.250.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798124851;
	b=p8LaQ4nRombqbt9YtlvJinYI3OHeBJS2juCEzU2YNTSiEdNDsMJMx+v06E34EKJlPAZv
	 zHqbg/GqLQi04krcDmhitQPu2XycJntv6+o3PeGxyw+9GHbJrr4jTA6jJzy9D8ppp8LPT
	 LKo7TSRe2fiUxI59fbdzDfP6CEw4Sc3U3VL1wHDISXPzxrPu7K20sIiAIPMbI0Uwcq9IT
	 BL2GgxFNbe1TYKnC2wgukBQMCLCHDfTkWsODNWzq4UkRu8KesewFkYisRVuIvMbozgIoL
	 JnUnYUqszk/6tT4M5V1IKC4cMRD8jiUWGnXHJPHscuHO4SwVTThrtSXbpIaQD2fmWZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798124851;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Source:X-Source-Args:X-Source-Dir;
	bh=j3H0qXofGbhx7LiFAlyyX6LV+mR+tsgW3i5ASw/0Kd8=;
	b=OSAcI/rEFegHw1Cgol65UMJP7zldmgXxLSSP526RCTWaFSGuhs2I9R6xXhYQqEjNRdC1
	 GFRgtk5rdDXxbD+xLY6hJhgMU+qqBMX4BtqluhLGe4JkZPwaQkxMF2oB91GjAAyzD8Zvj
	 t8yKA375poaM1ElIfTtdg7yfUhzkRsae0FiYJXRYPdREiT1XUwZcdp+WpDYqN4AwRi2Jp
	 pA5AA8XMZwEnYc9OZX7qeYDp1yC4erdzB1ff3nk4K+VJdoVgLJSoRzhLjs6mhiS9Ti4xE
	 unuyrDeaZeDz7sXHmpXvWbdYQKL/juL0wyhqIjz108PEHp9iVozRs/roGBNxhK0rbGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nyl.ro;
	spf=pass smtp.mailfrom=nyl.ro;
	dkim=pass header.d=nyl.ro header.i=@nyl.ro header.a=rsa-sha256 header.s=default header.b=ejFWDKxO;
	arc=none smtp.remote-ip=81.180.250.69
Received: from nyl.ro (nyl.ro [81.180.250.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E263606A31F;
	Thu, 24 Dec 2026 15:07:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E263606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nyl.ro
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nyl.ro
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nyl.ro header.i=@nyl.ro header.a=rsa-sha256 header.s=default header.b=ejFWDKxO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nyl.ro;
	s=default; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=j3H0qXofGbhx7LiFAlyyX6LV+mR+tsgW3i5ASw/0Kd8=; b=ejFWDKxOT/+j2cfBwHg3YWoNNU
	EfxtgZ7EkirTeshGUgNJ/IZM3yDDW+cuSnLNNg5WqRtnpsCaN9K8/PwbvVP+IqdeDX8hAM17HxYa+
	6GYa3aX2m1D6rGZxobZNT/lwAKz5ovWeqli0sz+Ka/5/PDCvEzRxFujW8e0sgEBiqB/LcX3wL9+Ja
	J+tp6i+fy0FboiIVLW71VkkhujGgrI2wIcWDWFeiZiqwrO/b0SLCa6rNsX9GRlJp0sulHe8hSfjev
	M+Wyg4puswo1yvpkJPNm7bwRAlTggfiSO72FAWVOcKm3vsZjoyUcmwmFbjDap4CGpku/ewPa1ZgoP
	80hMNaMw==;
Received: from [82.76.49.101] (port=54990 helo=arch-legion)
	by srv.nyl.ro with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <me@nyl.ro>)
	id 1xgkPc-0000000C5PV-2r6K;
	Thu, 24 Dec 2026 17:07:23 +0200
From: Nitescu Ion Laurentiu <me@nyl.ro>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Tomasz Figa <tomasz.figa@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nitescu Ion Laurentiu <me@nyl.ro>
Subject: [PATCH 2/6] dt-bindings: soc: samsung: exynos-pmu: add Exynos2400 compatible
Date: Thu, 24 Dec 2026 17:06:47 +0200
Message-ID: <22cb1dd7e97f06d15744f3c6dfdfa173d2cfd732.1798121855.git.me@nyl.ro>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798121855.git.me@nyl.ro>
References: <cover.1798121855.git.me@nyl.ro>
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
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - srv.nyl.ro
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - nyl.ro
X-Get-Message-Sender-Via: srv.nyl.ro: authenticated_id: me@nyl.ro
X-Authenticated-Sender: srv.nyl.ro: me@nyl.ro
X-Source: 
X-Source-Args: 
X-Source-Dir: 

Add the samsung,exynos2400-pmu compatible string alongside
samsung,exynos7-pmu and syscon.

Signed-off-by: Nitescu Ion Laurentiu <me@nyl.ro>
---
 Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml b/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
index 5bd39876e3b3..30ab589042a6 100644
--- a/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
+++ b/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
@@ -33,6 +33,7 @@ properties:
           - enum:
               - axis,artpec9-pmu
               - samsung,exynos2200-pmu
+              - samsung,exynos2400-pmu
               - samsung,exynos7870-pmu
               - samsung,exynos7885-pmu
               - samsung,exynos8890-pmu
-- 
2.56.1

