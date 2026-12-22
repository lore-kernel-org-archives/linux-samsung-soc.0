Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928133;
	b=k0xGFxPVpRA6A11JuJ3ywqhnN2TKC9yGAzJ0kNBtwpTX2wY2RqgX3TV7z0ZPfRQqFacq
	 dVA+TwboveGPjADxEt/E3oodjpuIxniMVTTZFsfeuJorbds5gXtAf2GHSm/RNAu5LNljN
	 r3uRdHO7xkRNc4NzPcve0z2hT5Ednxwh5VSdv1rh07nbrOPT0LJSxqmre4eUiR84eI3Su
	 MiCfhxFY3d/1GBk9l54IzzWprRyzgeSPsdcByklM+Jmahj6bGzqd6B2HOvvidFHJOfbMH
	 IXK18iqKUX2wMGyeZuIUKTyetqUMNTupg89tg9qEVN2yXklVpCxdJgByHTZ5Dcen4JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928133;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=m4qMijACiY2QQkx3Xjq3wTwGyx8JpQNLUdjVvsG1bIY=;
	b=uXXJhMJHiSwdi9rOFj/5pKgQVBpwZcOFQA9DB4WdODeb1Ty2gjmxuBHGHbzt7E+qjDwa
	 z7JxSymemtI+vsO78FJdCuW2Og6651uYdIrkgtWDtDmjbaPBOon/kNyBXqndQFYtPcI4N
	 pG3O5TcFHXtDrE7dg2z+CKEslggVTlYc1hxKhcmi137lYRtQM/lR0T+V9zhYe3CXJtwuX
	 FpqLLLTRYe4HmZhYKhXF05+owG6d8mJDeq4Jp1kp6pXKrJWCefKuxArU8w4hbolNNyJAq
	 TKBnySmOoxc+hQ7y9QMiuJ1upEg+69F31c3Seoq8e4lfyJtgYxULu0dn99hr/T3AEfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DVJU66Bm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D80B606A681;
	Tue, 22 Dec 2026 08:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DVJU66Bm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CDD91F000DA;
	Tue, 22 Dec 2026 08:28:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797928132;
	bh=m4qMijACiY2QQkx3Xjq3wTwGyx8JpQNLUdjVvsG1bIY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DVJU66BmFMGxHERhOIpn8dglzmvkXBl4sjuiQ6X6rlLzCi+LCzbWXZOwkl3x5VyXZ
	 L/3SoLknr6P+1HMzGH2ZbwFRAhh0nHkIJ+vkvr3mwfZ7WMVBae0rkZQn1sCncEoV6M
	 Xt0io9D8iIWKhHz5Y7rq/1CkvGuuRwoBETsAVFe89iGpzI+ZCn85cLCcU4FsmgFPHs
	 7AdUB32yiOvcc/bU+2iUAr9bGlgXavA9tmWk2oHiKS4091Vd0zjpzKOd3jjjtmu8R+
	 PsBFrC0dVco/WsR0FeFGIYwuluAHO2Ax9sXJ1KZFGizL1DsfELjYJPOGmkn4ki18ip
	 7h0es6dnhQBuQ==
Date: Tue, 22 Dec 2026 09:28:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aiden Isik <aidenisik@member.fsf.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, 
	linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
	Peter Griffin <peter.griffin@linaro.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v4 2/5] dt-bindings: soc: samsung: exynos-pmu: Add
 Exynos5515 compatible
Message-ID: <20261222-visionary-poised-sparrow-efdb38@quoll>
References: <20261221-for-next-lucky7-v4-0-53db140646c2@member.fsf.org>
 <20261221-for-next-lucky7-v4-2-53db140646c2@member.fsf.org>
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
In-Reply-To: <20261221-for-next-lucky7-v4-2-53db140646c2@member.fsf.org>


On Mon, 21 Dec 2026 20:08:56 +0000, Aiden Isik wrote:
> Add exynos5515-pmu compatible to the device tree bindings documentation.
> Use the samsung,exynos7-pmu compatible, as it works the same for Exynos7
> and Exynos5515.
> 
> Signed-off-by: Aiden Isik <aidenisik@member.fsf.org>
> ---
>  Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




