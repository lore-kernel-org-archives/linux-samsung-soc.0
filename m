Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798380685;
	b=CXEAKMc3Pbj5c0Ie6qMh4BTEOg+juqr37DopTBiAgfm3tr+PNjZ/vsv7OE8bAYfe7c5W
	 Gbrryc+oTaaQ6l6PJtfh99lJvmy6GgmuJKh4oUE5hJy9+PuvgEokgiXwXGaahaPJCPqXv
	 N70p2mnPCy0K+8y+UuD4qxNhIbp8KMtY0ZMncot8MiWiu2GzW2qHQJJOdivIoSZjNqxIl
	 DwUGJle0qasOur8wbQtC22NRIm68htGYrjXfBaF3FgDaeb/3EV1Q5VVAf0bBJvFsBmotB
	 SV8Ow4XyaBfvKXzFkTft0/NCHyHpVJFKRe2f8DKxd33P/p3Gu/yhI8x++cjoRji/xJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798380685;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=fLEgqUdBIbE6apXhN4VqEkFS8VStDyMuQeMUC/4mkBI=;
	b=ON7DNS+PurMidc5vt+sDbq1NkMMo5Y8Lx4/n/N94crJ9xkQ1b92AHaMHIoQIeI3r4dZU
	 5vwgM4f9dcuvtgF56V0v9K3TjDLntJelFhwb7TQTLuIyw3lWqMF1KUfZPnQ/IlzGNFmDF
	 NWAg39TIB1RrnLRW+mBvNIOW9RTr7rQBIMJ/3nN03spK1vgOkvGLXQhdnrs7Fzm0qS7+N
	 ckRAQkZaa6UG3l6X2UmVxFTKA0+tjAanMkV/DTbz5RKnUbLNTewLUstQNSvutOFK8N1fs
	 zOF38Nmp0+JUA9c4xIrmZxcYkdc9OTT9W84p6BYUdm8xsZSx8/lLTlgX2tzUQccSCJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=w3reV6tx;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07E34606A31A;
	Sun, 27 Dec 2026 14:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07E34606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=w3reV6tx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=fLEgqUdBIbE6apXhN4VqEkFS8VStDyMuQeMUC/4mkBI=; b=w3reV6txK5jMQIG5qf+LtZ0mhs
	C8UEOXirooaoX4+0y1yDHOnzkUwi/WB1R+D7oqV0silhQs/1O3KOERv5TFGr+tkQzRkP3WnAGblPZ
	51X/Mm9IDtMg8F3sYzNta7+X9KtcPI/C0eV+EZIDDQOpjFSJSPkmwSSf4cr9JoQhNUC9pWUlbOMln
	wCWwoF8RTvZP358TgDiU8nQQf6ZrkSBNBdTfcQeJxpUscovNiKP+rdC1j0m86hvzcpmT1TLyyFAR9
	OUeFFDPClGDHNFUg+VT0a+4wBopuJFbBheBNXQmR6H473A0Gt/LROFzjQ5z5E9Q1ystyQySQYLh3Z
	bdxLAQJQ==;
From: Heiko Stuebner <heiko@sntech.de>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Yuho Choi <oss.patchbox@gmail.com>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, Linus Walleij <linusw@kernel.org>,
 Alexander Kochetkov <al.kochet@gmail.com>,
 Srinivas Kandagatla <srini@kernel.org>, Vineet Gupta <vgupta@kernel.org>,
 linux-snps-arc@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-samsung-soc@vger.kernel.org, imx@lists.linux.dev,
 linux-arm-msm@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, Yuho Choi <oss.patchbox@gmail.com>
Subject:
 Re: [PATCH 08/12] clocksource/drivers/rockchip: Put the clocks on init errors
Date: Sun, 27 Dec 2026 15:11:14 +0100
Message-ID: <1S74tKlRRVijnVZfIPHHLQ@sntech.de>
In-Reply-To: <20261224013057.3518964-22-oss.patchbox@gmail.com>
References:
 <20261224013057.3518964-14-oss.patchbox@gmail.com>
 <20261224013057.3518964-22-oss.patchbox@gmail.com>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Am Donnerstag, 24. Dezember 2026, 02:30:24 Mitteleurop=C3=A4ische Normalzei=
t schrieb Yuho Choi:
> The error path of rk_timer_probe() and rk_timer_cleanup() disable the two
> clocks of the timer but do not put them.
>=20
> Put them as well.
>=20
> Fixes: 468b8c4cf396 ("clockevents: rockchip: Add rockchip timer for rk328=
8")
> Fixes: 5e0a39d0f727 ("clocksource/drivers/rockchip_timer: Implement clock=
source timer")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>

Reviewed-by: Heiko Stuebner <heiko@sntech.de>

Though I guess in a real world scenario, this won't matter much.

If the clocksource does not come up because the clock controller failed,
the system will have way huger problems and not do anything at all.


Heiko


