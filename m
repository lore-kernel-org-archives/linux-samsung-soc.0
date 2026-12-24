Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=81.180.250.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798124852;
	b=SKUlMChLrfHJbQZhuMZ1/wIaDxno7YUXHgkKbwBTPiY8At7roKr6KGTQoutP3VyViPRm
	 xyzO7qlhjqwh8UcOIb4QlK51aZiVWDgyCKg+OKV7Gfm4VmttXXPr2K7+NqQPT74p4lYu1
	 gd21IdPE5AaHe/uCKWVWhSYpjefrEqgfsT+bdER/ohhaY/bX0qrhM6u7xzviWpFaOmk6J
	 iq//LB2Wb8yEf7zVvEnAZZzGm2ZDh//Qk7yfXqAfPbU47Cs/RCi/hIzDzmUYtm6wnNzQi
	 7jPSjkbfCX8HRuNq9w9lSHTwV5b0tMR5MoswyAe7HgyJnHniXfpB5+Go61KuV3/yjKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798124852;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Source:X-Source-Args:X-Source-Dir;
	bh=PRR6xw0ZOAQtC0DxLgHMkPzwHeJM8DqSf58uZjur/z0=;
	b=B8vLAZ0bQhGaB/dvQHUFoR/m/UWo9TL7uOULKVfYiZ/2O2fzJXkFKpIsKt/WpQ/DoNSb
	 blXUAKO/m/8AXUYZuVj8Q4H6l235C3ywz2JoNhkHKlAtZflJMtj2HUrFQL5XX61FAM0RU
	 CABeef0gctoAMSpuCp/NHBan7l+LKfhU09lFY4WTgh/2QWazoz8rZPYMCTX3QiyN0/9oc
	 kBmBD4t1m7pU8ETMXzGzNnaB2LUm4L6BKuRNiy7jwFRAJveh4nrH0q4zTz3HOI+2qDnEC
	 ebTnRBfoP9/So2wS16QzoEG4BlRsLxG00Bpqw7zCYmuUpJSo/pjVzPC8RNtM9igjSYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nyl.ro;
	spf=pass smtp.mailfrom=nyl.ro;
	dkim=pass header.d=nyl.ro header.i=@nyl.ro header.a=rsa-sha256 header.s=default header.b="pUJoW/eu";
	arc=none smtp.remote-ip=81.180.250.69
Received: from nyl.ro (nyl.ro [81.180.250.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F076606A336;
	Thu, 24 Dec 2026 15:07:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F076606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nyl.ro
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nyl.ro
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nyl.ro header.i=@nyl.ro header.a=rsa-sha256 header.s=default header.b=pUJoW/eu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nyl.ro;
	s=default; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=PRR6xw0ZOAQtC0DxLgHMkPzwHeJM8DqSf58uZjur/z0=; b=pUJoW/euBerAZN+I3zEZXA9cDV
	nKifcLagnTQ0HtPkwTcFz3K+E5+4Nwlnu+U9J7Kdo7Tu4G/T5ICJEgoiwQS7OhTMQR8V9JEcYVIx+
	L7QKKkurhNCm2cHn2F0owLWb7RlC3cP4QgpF4Bq3yvZwcM/TlvnDWvzmjO+VstRgzlNFyfMEBYzcM
	4XId7ybJ8lB0uRZxvF8IbDXoympcJJsjq9PuM3vEksenBa6PuS3dgU4emIMf32W5RhqWVCf4yvo+o
	sOjgvkcYfXIPU/vuZE+9EUE2h6hWsVYHCaCY1r6ZXS25ogcVEodNkTduxkYvsW5VEl9V8hugmmpd3
	TX4WhlZA==;
Received: from [82.76.49.101] (port=54990 helo=arch-legion)
	by srv.nyl.ro with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <me@nyl.ro>)
	id 1xgkPd-0000000C5PV-2vbW;
	Thu, 24 Dec 2026 17:07:24 +0200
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
Subject: [PATCH 3/6] dt-bindings: pinctrl: samsung: add Exynos2400 compatible
Date: Thu, 24 Dec 2026 17:06:48 +0200
Message-ID: <6b6b6fc1a23c1d0fc109493c683a3ba51f773f2c.1798121855.git.me@nyl.ro>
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

Add the samsung,exynos2400-pinctrl and samsung,exynos2400-wakeup-eint
compatible strings.

Signed-off-by: Nitescu Ion Laurentiu <me@nyl.ro>
---
 .../bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml       | 1 +
 Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml   | 1 +
 2 files changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml
index d5200b04a1dd..a783128d7a56 100644
--- a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml
@@ -49,6 +49,7 @@ properties:
           - enum:
               - google,gs101-wakeup-eint
               - samsung,exynos2200-wakeup-eint
+              - samsung,exynos2400-wakeup-eint
               - samsung,exynos5515-wakeup-eint
               - samsung,exynos9610-wakeup-eint
               - samsung,exynos9810-wakeup-eint
diff --git a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml
index 7e49ca7b560a..5d00bceb6eba 100644
--- a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml
@@ -41,6 +41,7 @@ properties:
       - samsung,s3c64xx-pinctrl
       - samsung,s5pv210-pinctrl
       - samsung,exynos2200-pinctrl
+      - samsung,exynos2400-pinctrl
       - samsung,exynos3250-pinctrl
       - samsung,exynos4210-pinctrl
       - samsung,exynos4x12-pinctrl
-- 
2.56.1

