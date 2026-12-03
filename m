Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=121.127.44.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326743;
	b=MOYkHGH9RNxpsNKysWc1lZDuou+TIg8OgRgaXXVZybTKFBd1C4K+mEohG71okMMNkbKR
	 nzBfBYi8S+OSUVOTHljRYk9B5xxqSO5Wz5/j4WARte48sG1CaoxMj4wfE4TvjJ52nWoPu
	 Z1IV+FT8FbuBWd5q5l3TrBLgj0aH8nK9jIYu+wgkvhBnLI3bdMKr6n1xPfStXAfjz3Jhv
	 sR0J7+5eWOYAjjKWAchoFveJPqgWDevhiPiQENmHjPvbfXTbwm3aqwE0pv19T2WUT/u1S
	 GLwiJdXuGfBFnBCG7IrK94XsEmOJsUvebC8Nd3++9uJdi0l6deBIkIrj/WBO3+Bk2yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326743;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fVgxp67Oxn2zON+yZYfyGCOx2CHAmbRX0EOhXZyMAzA=;
	b=guU+ZTPflWM6Uhe6vvZZowWvdVe3BUHZ/5DUrR7tH6UkrBp0WA6s3DQDicLzLkDCFHgv
	 zV2+8yJ/1udioNZl5HjYPRKEOpgCU1jUZUVu2Y6Ycp3U+8xQHOQyy9xbRtLNrCxU7HPS9
	 Gt8Bf7Qu00e8tNGSAwXHXm0G4WhA7uWE7EtJgVCIUx9bApD+oiV890JnH8AjGK0n5NpKx
	 ixsXfOmryMh9A5ApCHf2ZTi85T/1cc0sJQatptvZ+n8qADBQ9HHbQjfdY2D/c4nszYcnw
	 L46iyvQILjuMeXX1j/Ifj9Jg0ubbYm+a4yqWqhJfQt8gh0ffKsP9hB3zJMINtjbRrOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lineageos.org;
	spf=pass smtp.mailfrom=fe-bounces.lineageos.org;
	dkim=pass header.d=lineageos.org header.i=@lineageos.org header.a=rsa-sha256 header.s=fe-2eefaa527c header.b=pkwUvH2V;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=USsGN0W2;
	arc=none smtp.remote-ip=121.127.44.73
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F9360A3825
	for <linux-samsung-soc@vger.kernel.org>; Thu,  3 Dec 2026 19:39:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67F9360A3825
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lineageos.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.lineageos.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lineageos.org header.i=@lineageos.org header.a=rsa-sha256 header.s=fe-2eefaa527c header.b=pkwUvH2V;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=USsGN0W2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lineageos.org;
 h=Content-Transfer-Encoding: MIME-Version: Message-ID: Date: Subject: Cc:
 To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=fe-2eefaa527c;
 t=1796326735; bh=fVgxp67Oxn2zON+yZYfyGCOx2CHAmbRX0EOhXZyMAzA=;
 b=pkwUvH2Vsm+UM70f/yvqxmbfhSjCfSdZU4jWZal+JMRGjENattXCTNsEn92q16ym426V2NrMD
 JgYWwuKKkMDUwFKYBETqtFAfCczQPT3SWXlYHTAq+JNSJoW7q+L65eSaa51M0ajl0HQQxodn6EQ
 9B7KQInJKNjQbipYqxwXD2c=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: MIME-Version: Message-ID: Date: Subject: Cc:
 To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=default;
 t=1796326735; bh=fVgxp67Oxn2zON+yZYfyGCOx2CHAmbRX0EOhXZyMAzA=;
 b=USsGN0W2YkUK1xMPbn7obW0UnD7phir8ptgrZnmVrLfX8KMoEOz3r5JMsL7QUg6NerQvZk1Fa
 UjQmgOvXDzoXNc3+3cKsfsR931A21A5DRNt5flqhXkXvsdYH60DvWNsWaeKKYIpPVmmXiRuLGVG
 E2azrt5X1sFDKwgHdR0FHOc=
CFBL-Feedback-ID: 6b11c54eee74d5a95bc02f23:f5f62bd6a9ee61428cc923cce34b9956
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b11c54eee74d5a95bc02f23
X-Forward-Email-Sender: rfc822; tturner@lineageos.org,
 smtp.forwardemail.net, 121.127.44.73
X-Forward-Email-Version: 2.19.47
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Thomas Turner <tturner@lineageos.org>
To: semen.protsenko@linaro.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	peter.griffin@linaro.org
Cc: alim.akhtar@samsung.com,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tturner@lineageos.org,
	alexey.klimov@linaro.org,
	phone-devel@vger.kernel.org
Subject: [PATCH] arm64: dts: exynos850-a217f: Move ramoops past the debug snapshot header
Date: Thu,  3 Dec 2026 19:38:48 +0000
Message-ID: <20261203193848.2516002-1-tturner@lineageos.org>
X-Mailer: git-send-email 2.47.3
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

The ramoops region at 0xf0000000 was coming back empty after a reset,
as S-Boot keeps its debug snapshot header there and reinitialises that
memory on every boot.

The vendor kernel places its kernel log area right after the header, at
0xf0010000, and that range is preserved across resets, so move the
ramoops region there.

Fixes: 3836879a69ff ("arm64: dts: exynos: Add initial support for Samsung Galaxy A21s (SM-A217F)")
Signed-off-by: Thomas Turner <tturner@lineageos.org>
---
 arch/arm64/boot/dts/exynos/exynos850-a217f.dts | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/exynos/exynos850-a217f.dts b/arch/arm64/boot/dts/exynos/exynos850-a217f.dts
index b5b66c015e1e..774995e66034 100644
--- a/arch/arm64/boot/dts/exynos/exynos850-a217f.dts
+++ b/arch/arm64/boot/dts/exynos/exynos850-a217f.dts
@@ -86,9 +86,9 @@ reserved-memory {
 		#address-cells = <2>;
 		#size-cells = <1>;
 
-		ramoops@f0000000 {
+		ramoops@f0010000 {
 			compatible = "ramoops";
-			reg = <0x0 0xf0000000 0x200000>;
+			reg = <0x0 0xf0010000 0x200000>;
 			record-size = <0x20000>;
 			console-size = <0x20000>;
 			ftrace-size = <0x100000>;
-- 
2.47.3

