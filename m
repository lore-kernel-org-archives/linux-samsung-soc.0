Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797608915;
	b=12wY4hLQuOJa2rQHUG5sIFSJpG/K570jezX3QOG0D+1Ste1HJ+wtNd3Q1DVi2JGw8mzo
	 qlc3nsCr0f1nE3BQwSLUPW6JCB7djcO1HBAVPygF4g8PdAYFjsMWZFl5QQ5Uuph2fac5E
	 3SfYj9KmORvTfRKrhaVAZOkfZx1JypzXntKJ9ChXdZTD2o7Vf0rqKM21dLEvWmXkTAzqh
	 4WvA9VpQ7UOycefqR3Vaq+LgK0l/rqfAK1jTTCsNtewz1fTumoxQtWPky1kiUCSYA/oXu
	 J/ioGANtSR6lj27Z3GU1AWJFSoyiUEyrTZjPQpwgFJ6RkPsbsXm672/GcQl27vE0i4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608915;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MjMJBZzLuD2QTQdJOSypCPxoc0H+/JkNeH/UHj2HO3U=;
	b=1GzaCVCBjHsm6br3ywooZsCPfDIYvj9M6XRQ8m+LsG0MMIR2+7CSwafdRpxtlswho7GU
	 FvlFtTR16CpPp4lKY3pflwAIBoc/Yi1vEBh2ddBZlkEV9cfpG4Hpe7qWKaWIHykyv1gnp
	 DktP9vuf+OO/h6h++w6BvmV7vjGfwBIxbKq2tRutK+ZYYA/UAe7T6vDX9t1I1nVdNXhsc
	 VJ8poL1+J9LuGwPDK5owC4uYkm0wve0SzgLGYB2e62qOQPcn3533Y+TH4GYkT3UsXgP2i
	 SNG6x6BVPiJnK8sL3fsieswj6Ug9eE0/Fjaqu0MOa+EQgKc+SOd3n/izv4ZVE8ioPJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K2x60dVO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0289606A6A9;
	Fri, 18 Dec 2026 15:48:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K2x60dVO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797608914;
	b=mN7b+50oUaETRAsX6QTqhC72R0AHULp/3M0PtNrJAMuw9039eXAqJnjMQg9Cy6AW/1eN
	 t4nKf3JJQAhbOARVc7lX11tFds04LSz9AHQL7ByErvP71rLBXG7xsbHpZEZSUimEkejdw
	 ph1F1y95MOsErrHh4FLm6Mb4Epv2TqB1S/4CNbgoZID5Q//jZJGH/i+MIH+Em8CBex5W3
	 ajKKDb7EQ8eEGmh0s+YVTsHIhpzeTiMEfY7ZjfaJhpYCXsIzNLipKvDtbTNr8BEAV3LNh
	 LHUayotoXsx0Y/Ot+JJUYlIjXeaDIaqdwJh6wUns9HigOSkrAfliOxdhma27ZgAUudA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797608914;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MjMJBZzLuD2QTQdJOSypCPxoc0H+/JkNeH/UHj2HO3U=;
	b=WTH7FU9zDOEtMdRpUNa/jkLEgxrwuSfdFmMc7KykDYwsQ+U2yF4mZCOBL2Rt3Am9CLfM
	 naZoRXHi/zRyXmspXBIjzWnCkmDLeBjFk0jtJp3nfo3yn5tYmih0yXNloEY5fbVSIYsZQ
	 ceO/wbW6v6ezxsIA20OnRNvqS7Zc6G/iuupp20ku8q0Fkga9BhEp2cLqXbYRaYV+t6hDR
	 SvGBsSHwpH8sLr8/87rsfwMAomPsKvmcI5zq7zx+Ws29QyUTXj8Fp7n2FYkT/w0FYe2ow
	 EElb8gAyob0jGWGGALoKwXYvP7OfRRx4MTlG7sjVu4WeiT9r1uWIBjndqoVpvIruqVw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 19AF31F00AF1;
	Fri, 18 Dec 2026 15:48:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797608914;
	bh=MjMJBZzLuD2QTQdJOSypCPxoc0H+/JkNeH/UHj2HO3U=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=K2x60dVOmKUg1ZVG5qN6SivarXiTXIia9ZrLN3PZ1orYF9EamImqW5oxk2dTIux3Z
	 4yyvL3fXhwUyifwnELksk+0TMeZA0dQu+hR6INH5WEuovZGvtlckHhW5tBbdNwcPYg
	 xbQh49COzXfguZlSgT2HqoLbVAORUl6zjMoCzBZ6V2RL76mVlXKOsAOqEC6mxg4q/n
	 zNKsra0cbQ415p3lNbZ4//jAgSRxJtP9sj0SmJgLejD3+4yR6J60UsfjnVPvly7Pyn
	 r/aeHdFYWwJO+KO1aJxl55clkOs+j6fzlAGrhIDK7pD4wPDbti/rFG2fJmm+T1Poa/
	 OdLDCiv1zvAuA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8A2EA55392;
	Fri, 18 Dec 2026 15:48:29 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 15:48:29 +0000
Subject: [PATCH v2] clk: samsung: clkout: add Exynos7 PMU support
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
Message-Id: <20261218-clk-exynos-clkout-exynos7-v2-1-b6ca4ce788d8@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyjHQUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ML3eScbN3Uisq8/GIQM7+0BMoz1000SUpLTjVJtTROtVQC6i8oSk3
 LrACbHR0L4ReXJmWlJpeADFSqrQUAiNfk8H0AAAA=
X-Change-ID: 20261218-clk-exynos-clkout-exynos7-a4bfce4e93e9
To: jbrunet+clk@baylibre.com, bmasney+clk@redhat.com, krzk@kernel.org, 
 cw00.choi@samsung.com, sboyd@kernel.org, s.nawrocki@samsung.com, 
 peter.griffin@linaro.org
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, alim.akhtar@samsung.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797608908; l=2847;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=g0C4ukTN48mKh5k1dcFmErIpo+FnhCP2au/S9hIJwfk=;
 b=EldsIfFjpsP6N0X+5U2HPwtRkA2pyfmbjZ92saMF/sIV5eUeFstGx7qTC31GgJhsolQ26Frl7
 yIrtz7aOi2NCRlOxsbxMKpnPzUpaEEMwNOW9gOyt0A+wra5xXM3fzue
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

Because several newer Exynos SoCs (such as Exynos990, ExynosAutoV9, and
Exynos2200) list "samsung,exynos7-pmu" as a fallback compatible while
using a different PMU register layout, only bind the Exynos7 clkout
entry when "samsung,exynos7-pmu" is the primary compatible string on
the parent PMU node.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
Changes in v2:
- Restrict the samsung,exynos7-pmu match to nodes where it is the primary
  compatible string (index 0) and return -ENODEV otherwise, so newer SoCs
  that list samsung,exynos7-pmu only as a fallback compatible (e.g.
  Exynos990, ExynosAutoV9, Exynos2200) do not bind to offset 0x0a00.
- Link to v1: https://lore.kernel.org/r/20261218-clk-exynos-clkout-exynos7-v1-1-eb5dbdfc632a@gmail.com
---
 drivers/clk/samsung/clk-exynos-clkout.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/clk/samsung/clk-exynos-clkout.c b/drivers/clk/samsung/clk-exynos-clkout.c
index 2d65f86..a535bfc 100644
--- a/drivers/clk/samsung/clk-exynos-clkout.c
+++ b/drivers/clk/samsung/clk-exynos-clkout.c
@@ -40,6 +40,7 @@ struct exynos_clkout {
 
 struct exynos_clkout_variant {
 	u32 mux_mask;
+	bool primary_compat_only;
 };
 
 static const struct exynos_clkout_variant exynos_clkout_exynos4 = {
@@ -50,6 +51,11 @@ static const struct exynos_clkout_variant exynos_clkout_exynos5 = {
 	.mux_mask	= EXYNOS5_CLKOUT_MUX_MASK,
 };
 
+static const struct exynos_clkout_variant exynos_clkout_exynos7 = {
+	.mux_mask		= EXYNOS5_CLKOUT_MUX_MASK,
+	.primary_compat_only	= true,
+};
+
 static const struct of_device_id exynos_clkout_ids[] = {
 	{
 		.compatible = "samsung,exynos3250-pmu",
@@ -75,6 +81,9 @@ static const struct of_device_id exynos_clkout_ids[] = {
 	}, {
 		.compatible = "samsung,exynos5433-pmu",
 		.data = &exynos_clkout_exynos5,
+	}, {
+		.compatible = "samsung,exynos7-pmu",
+		.data = &exynos_clkout_exynos7,
 	}, { }
 };
 
@@ -103,6 +112,10 @@ static int exynos_clkout_match_parent_dev(struct device *dev, u32 *mux_mask)
 		return -EINVAL;
 	}
 	variant = match->data;
+	if (variant->primary_compat_only &&
+	    of_property_match_string(dev->parent->of_node, "compatible",
+				     match->compatible) != 0)
+		return -ENODEV;
 
 	*mux_mask = variant->mux_mask;
 

---
base-commit: 60ccc01a9f4ee49ac547ad6aac85d22dc7d49486
change-id: 20261218-clk-exynos-clkout-exynos7-a4bfce4e93e9

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


