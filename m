Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881597;
	b=NqItca4rpJEUwCOqbggS1oVSPvzr4QWr+RBoLn/YKx+TrTQSjY73MThmyDxgX9u3pTTh
	 dCLa2BbqVs+sc4EEyophWtv0U+1UXKyBzc6nKwpf/20zUJQmwvmpuaBl2mhIg/kHv7mDb
	 du+klQlgQNspQD8OpJuNflheJMIghb0rZUEOsJzJhSIPaRhEL6phW8KjXwDvqoEUauG5w
	 P2sfmV+Chi4VxOMwS2wBX5uvU2LSoSJQel1mJidn5Ps/p8GHdsjzgULH2TmNzY9sp2jKt
	 gKeDkaRd9M/mz78I9V0xEvKOMZS/CRMnbVgOgcCBlDaOwzSSCs7bITHDvL8o3DYaExg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881597;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=iCeRIcmAg1JnTd5APA/3y1gT7t6zrQYZKtjvXzSse98=;
	b=EltYIREtSaY1OjEv3tpGGIo6NSL/y0tCGi64/2A69fz94Bcs6FwIu4MeegQsfTIe91c4
	 abha/vF9Kt0gX/KUNIL6pik7DVhJ7tBgV18l4vkl7jRDDePySTrQbYr8UKDpzGwHkDgYM
	 f0pHaa/vigMdLbCkcWoKPp9p0vnbKwe+MQsUxSFkKFopyV/5vXoC1qaxUijVRHNS1rOMc
	 z+t23BLGN+zb3VTs4IkJkAOBifhiKQzqZ6DXd/LFhB7Srf0SePMgg1J+xHL2i/5ln13VD
	 VPz0I/nAJG2n7JukKBp4/qKbvF7tOm2BW94VBvi4k/pywbisFvbNk5plbCMlKLGpltA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWauaAEH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA610606A681;
	Mon, 21 Dec 2026 19:33:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWauaAEH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7470C1F000D9;
	Mon, 21 Dec 2026 19:33:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797881597;
	bh=iCeRIcmAg1JnTd5APA/3y1gT7t6zrQYZKtjvXzSse98=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hWauaAEHHYPKAqgw9kUlkh6kUgbtAMH96bFqu42ouO2Zx9/qrGxxmOPP48uDzbSON
	 S22fvgA/00iDy64Qm8ejDTqlVPOLCJzMqMp7CynhdguZYhDyYgBWXW0GH+7jXolPiY
	 54HPviMIjCzKoyw8XH3XbpEWcsCTd2N5lnogPmmLlr1NrXoUHP61UG/R+z1hkPMcCA
	 lPhUkxsAyIxZ0evI+f7cU5wocOwp7+9UKy1txHiHJYBAEzSZh5pYn8BCWGxhVLFmTQ
	 qVxC5s0cYj4RaOslWwmhHer07niGl6gYgtRW3ndgnWnSCdeTWheuyG/e83ibeeHo78
	 r5MgyxE3h7e5A==
Date: Mon, 21 Dec 2026 19:33:12 +0000
From: Conor Dooley <conor@kernel.org>
To: jiangtianyou189@gmail.com
Cc: bmasney+clk@redhat.com, s.nawrocki@samsung.com,
	jbrunet+clk@baylibre.com, krzk@kernel.org, conor+dt@kernel.org,
	sboyd@kernel.org, cw00.choi@samsung.com, robh@kernel.org,
	peter.griffin@linaro.org, linux-samsung-soc@vger.kernel.org,
	alim.akhtar@samsung.com, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org
Subject: Re: [PATCH v4 3/4] dt-bindings: clock: exynos7: Add MCT, AUD UART
 and SRAM clock IDs
Message-ID: <20261221-frozen-stride-3ca005e3a8df@spud>
References: <20261221-clk-exynos7-peric-mct-aud-v4-0-9de60e4c7917@gmail.com>
 <20261221-clk-exynos7-peric-mct-aud-v4-3-9de60e4c7917@gmail.com>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="LT/DPKoem/zO3b+M"
Content-Disposition: inline
In-Reply-To: <20261221-clk-exynos7-peric-mct-aud-v4-3-9de60e4c7917@gmail.com>

--LT/DPKoem/zO3b+M
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--LT/DPKoem/zO3b+M
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayl++AAKCRB4tDGHoIJi
0qDNAQCH/6xJSnNPJ8jOyoRUux6juU2MRcIBfngfV8tVM/dD4gEAtxqbEnOmYn3+
fvcxj640XLp30Zbwq92yy9s01AmRXgE=
=NCuI
-----END PGP SIGNATURE-----

--LT/DPKoem/zO3b+M--
