Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469969;
	b=RIfT5lJhjjtT+DSVubHVTOwUlcWl10VkHhVUjuAzXCZKyUNl4bXXqZObEiO/MVZ7fSeL
	 VQ1ZNbX2bXYVOwX4c59bFUt5RgUmcAFTs68r6hwZ5XXeJLBK6QgkxZ0Hc+Cy8Mtp4/oTH
	 STsfm1bWunICqbtql351m6RY7GJOLdqu2Ly6XML2lw5f9ak544aqoEq809u3fklacgx6V
	 ewferOBgPipvyMH5vtqDKrUpFqu2GpxTdiBJO4DDWgIq5Vt90cLrns4m0No9EbkoSl9Cu
	 VOZcAn8GzWlR7JmSfUXCp3CoyBmzqZ+UELShPAAJO93cFCPnsXfWjvPgckilI+0E2gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469969;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vBDKyezxd7ab97CJbhwvaJhvntsCp5Dd9kopK5FZ9qc=;
	b=sGvxJGC5L7hSuE71f8NGe4ki9VRyfip3KX4CnBZzDZqx3ZS7H7UjkinEcqxyxc+JJucy
	 MYD07xj+pBo6kuzM7IPjKaMPqQqPUIvUJp0tsPJ0N49IhhLKheysqPaAiCcAJ+eJPHLxm
	 ULH9MG1cxIMMim0auFthSRcT5C0ff5AI+TJuKsiKtW0/AMTTT7IGouaSuxsr3KrGA4jPe
	 9tJqeTSIHkFuwfW72+zpXjk6BoeWDAXJ2ob5O9rfswT6pVYBS7MYFV+5+G6b6+YXeA6nK
	 60RAPUCdRKGE+nOk0wntfjAVwtm/13JeQqm5miofAA7wgKz1kt+XzWNtBWz0ZA1s+rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fXENwg8d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 047F1606A31F;
	Mon, 28 Dec 2026 14:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fXENwg8d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F4881F000E7;
	Mon, 28 Dec 2026 14:59:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469968;
	bh=vBDKyezxd7ab97CJbhwvaJhvntsCp5Dd9kopK5FZ9qc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fXENwg8dNuRsmP0NjAnN1p5iq/Sem6VIQzXyr7+yjyFlSjJXroohsx7OmCmmA3xp9
	 5oL8cocol2JuYDnaJGlQKLJQbn2pt2fKk84a6A8di0tuntizFT42T0x0AFGYCAirh2
	 ce/jI0CYLYcp1uv2rKWENuU3o83itKpu1PzRFmJz5TlOHUgZqjpsvigmwaPVcRVa84
	 KM838hH8hscFTfwO8P2piK7BKUMMtbzlwoCnY39AojF0cXc+qewD71/jHTRtzcorOA
	 h4AbE1VTdnmIJ+ZSwDvn+cX3VZDqMmzVGB2T8yS7GKgUmVFtRumzlW7h9iRMx3sFn8
	 chZSbw03V9C+Q==
Date: Mon, 28 Dec 2026 08:59:26 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, devicetree@vger.kernel.org,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Peter Griffin <peter.griffin@linaro.org>,
	linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: arm: samsung: Document preferred naming
 convention for compatibles
Message-ID: <179846996619.4182155.3707141271250993235.robh@kernel.org>
References: <20261225090624.37619-2-krzysztof.kozlowski@oss.qualcomm.com>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261225090624.37619-2-krzysztof.kozlowski@oss.qualcomm.com>


On Fri, 25 Dec 2026 10:06:25 +0100, Krzysztof Kozlowski wrote:
> Samsung changed naming of Exynos chips around 2020 and SoCs released after
> that have marketing name which does not match product ID register in
> ChipID.  A few chipsets were accepted with such marketing name for the
> compatible (e.g. Exynos850 reporting S5E3830), however preference for
> new devices being upstreamed is to use compatible derived from the
> product ID.
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> 
> ---
> 
> We had different opinions and different choices recently. See also
> discussion at:
> https://lore.kernel.org/all/CADrjBPp+fyNoPdix6=Wp4cDCRFq2Mui8NS6WENejcHn+H1M-jA@mail.gmail.com/
> 
> Latest accepted SoC was by product ID name Exynos8855 (marketing:
> Exynos1580), so shall we continue this?
> 
> Currently upstreamed is:
> https://lore.kernel.org/all/179818892435.33409.7695376578219695679.b4-reply@b4/
> ---
>  .../devicetree/bindings/arm/samsung/samsung-boards.yaml    | 7 +++++++
>  1 file changed, 7 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

