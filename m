Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798879897;
	b=vowPmDMStOFYnU/Yub59wLMSG5WdCnwJ7ud/AvVsHk6ny6HDfKoN8DfbWYJ3Y6+aFSsq
	 wxE3YcAwZTDeGyDUYb95a3Jo9oQQE9WUN9ixbOoE4CQwJeRTwvZBOQo+1L+K7b6TVQNFs
	 p1Hl4F4nfjzqvLD2tvZxGpchx0TaY8WqYFTt+REsKc0Fe0u7p+GGDQdnQrTZ5lLGt4q3q
	 5UBO8F8hVV1fCDwFKKdX3VPeEHwUImEQkeTizYv1r0VxWmc9M+K/yRSyyAEij7rx/vlBC
	 xveZmoIDFnyKuVUh/oxGmA+njhJJD6H8MwYSVzy8XmTDPyNbMAVP8CSanclgGT9WuHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798879897;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=j38zF5F4d069lKBTyRIiU76BnXR0mI1/aYQcQgQ8KLw=;
	b=Pq1A95WHC6Qq51B4OUBkj6v1eAnhPpM942t/T9EBxYIHffp3qJicL1SkLjENE1uVxQZ7
	 WZFtGHD6v9AfJoxkb8CvsLk+Vt1IcxZXZyi5zI2tMCnMG92FsV0m9FRVVy7k9hbdWPd7A
	 PYhRNrRWCnSJVrY8pQKSMaunzcyoX7bNtSH2MbfGXKA0zlTeVnActYS6FckyzN0jrXyLL
	 0vsjKg5iBqTIQv6IA+QXWSdaLWRoe1/iC1DPxzMh7Qn4RLrimmLM4o2c4tGm7e4bf4dMC
	 pwbvzvUNKVQbieeTRoOAjX4mKbWpZ3+TEwynjWZazRCBh7UfuLSPgL9B9KWWEi/+rkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=irz6o9GR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AFAA606A686;
	Sat,  2 Jan 2027 08:51:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=irz6o9GR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7205D1F000C4;
	Sat,  2 Jan 2027 08:51:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798879896;
	bh=j38zF5F4d069lKBTyRIiU76BnXR0mI1/aYQcQgQ8KLw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=irz6o9GRcnkfhMCVNgkBMvGGgAsmc0ZANmzBEBC1n6hVFXiGsX4LqS8sv0roh2aZN
	 +gedw5HgThPxMxKOGomLuCcJkFkWebTudUi+QMLLysOCa/EkpgbwwFKA1ZG7AesB17
	 sYFMUnfvfkqDlwwkGwR+vSZL2PB+Gj+PdoIReVYnjn3LSgpbwrjYr0/mBSJ3stse/F
	 nm9TaWG3DDPTnMV+mY/xRry1fgzQ9E5rxetC1aGf6fyAjJ4np4DV91qoifXwu+530v
	 D8StTU/DaqPPsMUErzVBzjUa/sfw478gIBYHaNwvCWeuGE66Hhtp3ShwAYspyMFNR9
	 93WWys4T3uOZg==
Date: Sat, 2 Jan 2027 09:51:32 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, 
	Alexey Klimov <alexey.klimov@linaro.org>, Ulf Hansson <ulfh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	linux-samsung-soc@vger.kernel.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Rob Herring <robh@kernel.org>, Peter Griffin <peter.griffin@linaro.org>
Subject: Re: [PATCH v10 1/3] dt-bindings: soc: google: add google,gs101-dtzpc
Message-ID: <20270102-poised-spaniel-of-completion-db3f18@quoll>
References: <20261228-b4-gs101-pmu-bindings-v10-0-7147996543f4@linaro.org>
 <20261228-b4-gs101-pmu-bindings-v10-1-7147996543f4@linaro.org>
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
In-Reply-To: <20261228-b4-gs101-pmu-bindings-v10-1-7147996543f4@linaro.org>


On Mon, 28 Dec 2026 16:46:26 +0000, Andr=C3=A9 Draszik wrote:
> The Exynos Distributed TrustZone Protection Control (D_TZPC) provides
> an interface to the protection bits that are included in the TrustZone
> design in a secure system. It configures each area of the memory as
> secure or non-secure.
>=20
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
> Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---
>  .../bindings/soc/google/google,gs101-dtzpc.yaml    | 42 ++++++++++++++++=
++++++
>  MAINTAINERS                                        |  1 +
>  2 files changed, 43 insertions(+)
>=20

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




