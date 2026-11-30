Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795998352;
	b=bPjs3ltEKxECLSqAHSjHwkwey3X2+q0XN0eOjNeBJk6oQfmfQpJwin7Ub991gLyKylYo
	 6s1tNIWTMATu3HIYAcEcu+mrLovPUUmi04cFYGQc/eDLlYwuGFMqyO2heWbExnYOsH3+a
	 QSJuu9Dk6uOhJKslelY+1hIzcTOVqQql3REalzROv8pb4WMuhWM7ONdQfjVKHJacHKbQZ
	 t/NkK8NF8HA4eefNcQWEyMQoweMlJh7gpO9tY9DjhpZu56XFqEWA1LWAKKXvlMg/cP4WA
	 Xu3eeKLj6cD61U1CfFpt7Pu80Fut5vJo3y43/Fmr5swDCDr7ZCdRqiIT33TxA2NN9zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795998352;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JEXrh9i9wspnESxWO7FBtapSviXWA3K0n1kTgB7m7uI=;
	b=Koz3ft44HM/p1pPz5YtTd3OTnfEPy9Le8JCkb+TKGKPBiAK1PMXi+MxQrfKu30bItJyF
	 PAwWHBk7cYj8t81Y+Qu2hrA6YYWgaMvUM4dcg+jd1KEZEJ9qGOcDDMe902QqQBKWilEb0
	 LoIsqfLsbRKPPwPehsYxAkWDLy/aCtTLRG8xBamcGLfbsngWFjYS/bsqf5NiYV6jl/JAi
	 2Vkn5wfRrHhjDPV1zFXCBFXExFehumbE8Ky+GL9Etg+8JuO0c1j3xr0nn3LOpTGjc1nWt
	 3fj1JkTSQyo4567b2hsIXE5n9PwO8oU61X6yKjfNgeLYMAYYkVTU/50mBJT8xpWdSnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EzWg0cq5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDC1C606A32D
	for <linux-samsung-soc@vger.kernel.org>; Mon, 30 Nov 2026 00:25:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EzWg0cq5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BC2B1F00924
	for <linux-samsung-soc@vger.kernel.org>; Mon, 30 Nov 2026 00:25:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795998352;
	bh=JEXrh9i9wspnESxWO7FBtapSviXWA3K0n1kTgB7m7uI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=EzWg0cq5sp/P3kMxWfFFZ4iI+lus3CS3b45qYVwPYcd9jEWxG8K6sAQF6gb/Qe5Ra
	 v+2wOG7xBKouBkfsMISMeYwnHrecqG3amwBo3qBMUde4XBnPcmptxrph+jl97Tk8S8
	 J5JUuXbj+ZKJetah9hiC2P7A6iTBkmXZFFUe4BugN4Z6IZPKT+ePSAml0ew6ECHmIt
	 FS91w1B8Ey0B/nGWUUJFKagxrPE7o6dRBbydl5uyKcVZaywiA+RTp0YTxQrdYcxfXF
	 G7H02H2+ifBOxTYrS0JFTtL4cRzzLE2Z7njfOIk7ilagd3wqcmamGqadYWpki/u5to
	 r2sbtTMectiEA==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so4398096e87.1
        for <linux-samsung-soc@vger.kernel.org>; Sun, 29 Nov 2026 16:25:52 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGphSW58tpuP8nt0tLZv3grLHXfRE1G94UI3ffjf2ctSa24mitI3LOdrFH1vvfOEHyz8JGexkUPbyhwJkeGqA9XXA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+WABFPKhbEtOx8qzeAGItujOyC2HDC4KoJkMaVhJiaVtlPo74G
	qHVcf65UuEvFRaPgMaR3q71kHz1zZGgFj8JXx9evzy4N0kAHSz0IWJWznvb9O778lnRWjMJibVB
	nbU/IeLLICcDxKgAQ7L9MH35YpNliKVM=
X-Received: by 2002:ac2:4f0e:0:b0:5c3:282d:4ee9 with SMTP id
 2adb3069b0e04-5c3282d4f55mr5429579e87.48.1795998349836; Sun, 29 Nov 2026
 16:25:49 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261114-irqchip-cleanup-api-v1-1-4a9d598b0bdb@nxp.com>
In-Reply-To: <20261114-irqchip-cleanup-api-v1-1-4a9d598b0bdb@nxp.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 01:25:36 +0100
X-Gmail-Original-Message-ID: <CAD++jLmT-D8gbeJM+w+s6=MYuYnHN1pF7t0Osbwn4nxM_Y1CBQ@mail.gmail.com>
X-Gm-Features: Aa3M54ozV4kMo1J7VtYrlzDggA1CUr1VdoqjrnoVzCJUDm0WakBPQGzWS0HfFNw
Message-ID: <CAD++jLmT-D8gbeJM+w+s6=MYuYnHN1pF7t0Osbwn4nxM_Y1CBQ@mail.gmail.com>
Subject: Re: [PATCH] irqchip: Convert chained handlers to guard_chained_irq()
To: Peng Fan <peng.fan@linux.dev>
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Andrew Lunn <andrew@lunn.ch>, 
	Gregory Clement <gregory.clement@bootlin.com>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, Ryan Chen <ryan_chen@aspeedtech.com>, 
	Benjamin Herrenschmidt <benh@kernel.crashing.org>, Joel Stanley <joel@jms.id.au>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Tan Siewert <tan.siewert@9elements.com>, Eddie James <eajames@linux.ibm.com>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Ray Jui <rjui@broadcom.com>, 
	Scott Branden <sbranden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Caleb James DeLisle <cjd@cjdns.fr>, 
	Marc Zyngier <maz@kernel.org>, Miodrag Dinic <miodrag.dinic@mips.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Herve Codina <herve.codina@bootlin.com>, 
	Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, 
	Jiaxun Yang <jiaxun.yang@flygoat.com>, Vladimir Zapolskiy <vz@mleia.com>, 
	Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, Anup Patel <anup@brainfault.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Samuel Holland <samuel.holland@sifive.com>, 
	Qin Jian <qinjian@cqplus1.com>, Changhuang Liang <changhuang.liang@starfivetech.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, Nishanth Menon <nm@ti.com>, 
	Tero Kristo <kristo@kernel.org>, Santosh Shilimkar <ssantosh@kernel.org>, 
	Michal Simek <michal.simek@amd.com>, Anirudha Sarangi <anirudha.sarangi@amd.com>, 
	Tushar Nimkar <tushar.nimkar@amd.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-i2c@vger.kernel.org, openbmc@lists.ozlabs.org, 
	linux-aspeed@lists.ozlabs.org, linux-rpi-kernel@lists.infradead.org, 
	linux-mips@vger.kernel.org, imx@lists.linux.dev, loongarch@lists.linux.dev, 
	linux-riscv@lists.infradead.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-sunxi@lists.linux.dev, git@amd.com, linux-arm-msm@vger.kernel.org, 
	Peng Fan <peng.fan@nxp.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 14, 2026 at 4:06=E2=80=AFPM Peng Fan <peng.fan@linux.dev> wrote=
:

> From: Peng Fan <peng.fan@nxp.com>
>
> Use the scope-based guard_chained_irq() helper in all chained handlers
> under drivers/irqchip/ so that chained_irq_exit() is always invoked when
> the handler returns. Handlers that duplicated the exit call on an error
> path or jumped to a common exit label simply return now and rely on the
> guard.
>
> No functional changes.
>
> Signed-off-by: Peng Fan <peng.fan@nxp.com>

Nice.
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
