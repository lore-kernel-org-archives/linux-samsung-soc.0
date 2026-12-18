Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797607340;
	b=NoQSkHUipOZZIDiSDTR5f734ks+8aXtu+RlkTS+KVXU5SEMGawc+Gw8wr2byZPoAYSQi
	 W0Y60cynvai7twRnP1teR/tbkpXrUNgl5Eunizw6QS3xgQdige2Qh2VVANeaVJ7Z0f6KS
	 aAweZ50Olgz+PogtAdsD5JPxHwzG6NYlWunzzorV5gBtG4Pis8oUvpJCSG/Qn89BefAuv
	 kM7F3c5OCbivWa2FqKswZJ6oKkdH1dYXUU6Lr7ZeYErlnFlokMpJa1tNsDZsiFLkXl2/s
	 +ESaWZ1mK5is7ILCibOUttdh7/20JQoLv1ZKwMI75XuoDeoOV6L3pVoZIZhHXfGurgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607340;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KMKvQlBE6UkvHb8aRAyeaYtuyUIFCxjViAEmDwCYICo=;
	b=c7QB9rJLTWtu6gWJGFB/kZDUH/8tqCpPQPXkPAwdHFiQpL9w4K9OUu0Dy/WNZ5Pm2yK7
	 KbdkvsK452c3EAYWQbYT5Y6Cx8VHEagFJIOgx1yBX4dTZuzNeUlB/5kmLqETNzrF65y2X
	 APIaKPl3IvQVr9XK83RyCuwDDo9iXYuIiZlMI6aNms/Ne2lNwixLyO/8Ajpm+LVdY0wjs
	 VoIdAEqoi63Gy5FeZIEwdl94ylGWbsnsK5R5+3eL1wK+6qRubR8GL0KYV5pGwTfqFzCsR
	 rGzy/ejDHxgSkHZbCYGkyP145Xf1HbjINLMfokJlS4HPEENptj+/FfCCwWsdoMMLarA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hNTO3Esy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D586606A686;
	Fri, 18 Dec 2026 15:22:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hNTO3Esy
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797607339;
	b=vms/onMuiW9Rlzk3r1Oe11yed4iLI2kpiFWU6jeQF8gdRi5sSYk2w+MxSdZ4C9bhKCz8
	 o/U8rm421CTMkQsiIELjs3s+FDWX7OixjGNE+ebqWlJ6HduqjysEJp3BiUZmryRXgSXBW
	 eDqeYZm5SwUG1psHTHso81ibYyvte2ls83a7Vkmc6s2V90laq3Ze7dXjZkqXntVq520pM
	 K2OmzO+pJhkCP6jKgkQs/3txF/PvoMyQ1Ycd93/0W+kweQr63vTpVxXa3BbgbAMrmVdP2
	 XOu9h5ORGucXHkFYN9RaERX5xHm8XfpnS9Ft3XR3wlTjINeTtnuPAiPXeKlM78LwLng==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797607339;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KMKvQlBE6UkvHb8aRAyeaYtuyUIFCxjViAEmDwCYICo=;
	b=LTLnVb0xRbHkYUgfJ661AEncqcWIKifyGVNGW3/na/6n49gQwUjPmBTEVQTt9wmJcPAl
	 4ealNcCe3GycWvtLx1VU735/IUFZjIRUNS7p7yjHS8q1T6LpZpZ/RHm9IUhA8tXyO2/tr
	 dqqxCY4XepXFruWHbiVperZwivk0mh+DOGC3gSaTMkNzl0WahxITKwe+/gfAhr8cubGtc
	 Lc4/1Fb1gd+73fcNO0LMO4UrAFNXyzUhV3Bm2/X0WWylEd08nuqSD3EzLVYz68An41G92
	 pNDZMpmLamqh9XDO9/oqmxLnJlZLgEcvuYNKoOpMHdb5hH/XtX52pe85Cn61WuPN3yA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6664B1F000DD;
	Fri, 18 Dec 2026 15:22:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797607339;
	bh=KMKvQlBE6UkvHb8aRAyeaYtuyUIFCxjViAEmDwCYICo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=hNTO3EsyJdQgPPF+7uU0/cZe9JgF7434N/fjMBgBAvrzfasX/XeChwYrzmtPhiQG3
	 bDXInHAlz3goPsAltYPWMVtZIacd47lngJHmyOB6cF4A7M5sXSpWRzGnoxk+UbH5FK
	 OfU/F0ZuhCHm6BNiSh/YC6+0P6GEVhEPC2u12nS2B1vMdI3k3CXCuIm8TBzxdwbpEm
	 RJcibm0/vmTnoL27/euwvupfCko+0VUPHGWiFsV1Bm8UwnyUVp3VU3Bbrl4lT0y2RF
	 OhlGtLJeGUUE8lhZG3BRPfYQCuZ+2txrKnPxcRBpnfzlFMOIgvQ9jP1klGYNiHJNya
	 3zNpsWccMcQHg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E7FFD55373;
	Fri, 18 Dec 2026 15:22:18 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 15:22:18 +0000
Subject: [PATCH] clk: samsung: clkout: add Exynos7 PMU support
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
Message-Id: <20261218-clk-exynos-clkout-exynos7-v1-1-eb5dbdfc632a@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ML3eScbN3Uisq8/GIQM7+0BMoz101MsTBNMjVMNjVNNlUC6i8oSk3
 LrACbHR0L4ReXJmWlJpeADFSqrQUAUWRo4n0AAAA=
X-Change-ID: 20261218-clk-exynos-clkout-exynos7-ad85b51c55c5
To: krzk@kernel.org, jbrunet+clk@baylibre.com, bmasney+clk@redhat.com, 
 sboyd@kernel.org, cw00.choi@samsung.com, peter.griffin@linaro.org, 
 s.nawrocki@samsung.com
Cc: linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
 alim.akhtar@samsung.com, linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797607338; l=1440;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=gohrnP45TeZ3odlT5CYeyBcdnUGG9JlRKG89miARfFA=;
 b=nF+SwMHVooqKfbnl74YkpiH0Mysxrfxs7qhhEjnNSRobTLyjKJsWO7eBXN/RESqhZ+Z1zKu09
 GLGtyYj6KZwDV2RGC3fU1j8/wIRkGNxG0Zwf1nsyO+krMFmUa9JmxDs
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

The Exynos7 PMU (samsung,exynos7-pmu) uses the same PMU_DEBUG register
offset (0x0a00), disable bit (bit 0), and 5-bit CLKOUT mux field
(bits 12:8) as Exynos5 SoCs. The Exynos PMU driver already instantiates
the "exynos-clkout" MFD child device for samsung,exynos7-pmu, and the
exynos-pmu binding already allows clkout0..31 inputs.

Add the "samsung,exynos7-pmu" match entry using exynos_clkout_exynos5
so Exynos7 boards can expose XCLKOUT (such as the 24 MHz audio codec
MCLK) through the Common Clock Framework instead of poking PMU_DEBUG
directly.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
clk: samsung: clkout: add Exynos7 PMU support
---
 drivers/clk/samsung/clk-exynos-clkout.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/clk/samsung/clk-exynos-clkout.c b/drivers/clk/samsung/clk-exynos-clkout.c
index 2d65f86..0f43aaf 100644
--- a/drivers/clk/samsung/clk-exynos-clkout.c
+++ b/drivers/clk/samsung/clk-exynos-clkout.c
@@ -75,6 +75,9 @@ static const struct of_device_id exynos_clkout_ids[] = {
 	}, {
 		.compatible = "samsung,exynos5433-pmu",
 		.data = &exynos_clkout_exynos5,
+	}, {
+		.compatible = "samsung,exynos7-pmu",
+		.data = &exynos_clkout_exynos5,
 	}, { }
 };
 

---
base-commit: 4e531bbd707b86f361e3049cdd9ce85e95f68999
change-id: 20261218-clk-exynos-clkout-exynos7-ad85b51c55c5

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


