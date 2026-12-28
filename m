Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453990;
	b=rqgcBXnSDOSMZz15Y/VWEFL9FZjy3obQO8JohzpsrXtfoj/qo6+Yg7q2Pq2DajI9WA4T
	 5/RFCsBYl395qtjdHNjUh28+Q9EZv9BErtZ+Lk8KvgZeL9h9YzIel9Zfruw63KpcIl60Z
	 nsuv8Ax1A2OUhqydLN7IAotPtEviEvBHnPmNLjmOtY6MGl+mumJWCzxNxR8KyQnulKi/+
	 sTlKC5PD0V4h/cbjaEN5s1RW2BLD3WUg/GY70N+MUEwIXAu/RX/60fMgeOATdR7TnHmc/
	 NMOQQK74VLPIlt0Zuq7V0YEkK+bPBijl27lKFKt4aJ6ZfO9Rpl7VuajK2QTgqcOzmOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453990;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=DApJh3P1ZK76njUJZmg1Ggzii8Rps+uV2y95R2TxVPA=;
	b=uzaljQ9E5L0iOtud+8DGRzs1n7diz9tEKoa8oC1T0IUlJgKS6gI5CUI7Xc98i6Ko8mQu
	 O+2ewXrvFE32sJXA9j0IxYLiqQizaCa8cub1SwNGbabhl2ako5H93gbk0VavYSY0qIzOt
	 O0gNZIszxHOtq3/F2CLera3el9raLU+KpPpAT57u2C6h7HmKpdsgKekh+tQxjP/FhwYgI
	 GlySQGT/BkXUhSMMPOjMOkUkE0K3umZOCrFRMMWSVZPa97LNjNHaFiRATyW/CV6/5EOsQ
	 Gegfed1BIA4/b74myix5TMP7rGBdsVNeesjOuNyt7VxTlTLaQI8DRU9M2f+pBXTQzpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AWZLa0uP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCE0C606A31F;
	Mon, 28 Dec 2026 10:33:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AWZLa0uP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C5E11F000D9;
	Mon, 28 Dec 2026 10:33:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798453990;
	bh=DApJh3P1ZK76njUJZmg1Ggzii8Rps+uV2y95R2TxVPA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AWZLa0uP/93AKcFq3M8JrB2Otro7+8lV/+SBHYThkPtBoTZzFnNOR3Tq2FQfQBxY1
	 SQbobF69EqPMvtfME2Vf/r2sO3unZlTlfeKwyTtsZJmRKq2pMI6zA7d94P+HK12bIX
	 DbcZ+Zoa8p5vzJ2TcTPTkBFDDu7/U5RS7OIEDUXW6JK/HQG0OwPVoxuGw88VxtQeFC
	 4XMGkV/alSsoLf/5yFsBQeRJO+RUbS4JmUzfBfrh9darYGoeyYJsd87F9LgYR68izi
	 CPuKJCvVLyNH4SO7Lwe4yXrNHoNQL9K2ufnt0RJSVzwu+z/RW835bVjBFzogIfQvgM
	 jkDZvGejwLJpg==
Date: Mon, 28 Dec 2026 11:33:05 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Adil =?utf-8?Q?H=C3=BCsrev?= Tepe <tadilhusrev@gmail.com>
Cc: Sam Protsenko <joe.skb7@gmail.com>, 
	Alexey Klimov <alexey.klimov@linaro.org>, Sylwester Nawrocki <s.nawrocki@samsung.com>, 
	Chanwoo Choi <cw00.choi@samsung.com>, Peter Griffin <peter.griffin@linaro.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] clk: samsung: exynos850: keep APM RTC PCLK always on
Message-ID: <20261228-spiked-emotional-bloodhound-3ae6f0@quoll>
References: <20261224-clk-exynos850-rtc-pclk-v3-1-3100b968f26c@gmail.com>
 <ed714090-fec9-48f2-9e17-545ffd33d962@kernel.org>
 <20261226195731.2164182-2-tadilhusrev@gmail.com>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261226195731.2164182-2-tadilhusrev@gmail.com>

On Sat, Dec 26, 2026 at 10:57:31PM +0300, Adil H=C3=BCsrev Tepe wrote:
> On 25/12/2026 08:39, Krzysztof Kozlowski wrote:
> > So maybe clock should be taken by APM/ACPM device? Does the firmware
> > operate/needs the clock regardless of kernel driver?
>=20
> Yes -- the firmware needs it regardless of any kernel driver. The APM is
> a separate always-on microcontroller; it reads RTC CURTICCNT over APB
> from its own power-sequencing handler, which runs on coprocessor
> (WLBT/GNSS/CP/CHUB) power-up independently of the AP -- before any Linux
> driver has probed, and while the AP is suspended. The consumer is not a
> Linux device.
>

OK, this will wait for merge window to finish, though.

Best regards,
Krzysztof

