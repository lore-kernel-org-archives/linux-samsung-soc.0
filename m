Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928132;
	b=O31VmKm2hwh2FbaYMmwoOaSgvx2UcRYnl9ZkZGZhukF3oYshDA0dEWBRhv3H6/1vJhVm
	 Hp1jeFsdL1f7QF5uwjA1UHgXCwwuz0oNcVhbxTMp4wiFfoK+eVBW0VAw552gSN4wcYumF
	 qO0o4KEkgAJt8276rnyXTRTyuGlM91VXq4t25MKKDmWCX/KX2PaE27Gey/XOiayfefZFy
	 Y5uFyZPdH9ZQyF1Ywl4of6QTDqSa9Y+zYZx9loM1/tupjsxD+9Sh1pym7BDndQb6BQjNZ
	 OoHF4QOqnjMv2pUCE4fcUHHtyrbqYlO2eDPgTFgs1oqk1kO3qvgrkmSYCjF++HXCUNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928132;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nt1RpmdisYati2AIK79YfQPjQOBL/sDWU57Tl+lISZM=;
	b=V3ttOBgcKc4g5ZLVU0AIwzdrdzZ+scEqf2DandrPvDRFimzaxQbhxFJoLfe2knf8F3bG
	 4KE2GjL6TovcVJYsr+hFzfLNr6o1kU67Ywo79UPv9g9g/IHzASNStadBy2Ds+22iJSP+k
	 e5AX/gYE0CIq/vpx5uCREAbtrJ5kQRBdCupYCnHsF95Fhu6YJFon+aGS0cx4HU/48e10Z
	 1INLNWCA6V5G8IqWoO9rbcV/r23RAc3PNmDWqD2FFGJ/EZrrN8QXS8uMKe7cXruMm+hkn
	 FexVUy4EVcJIniSaaQXlW9H7swSCf+p+pYSnivnfHHuvYru3ZSEJVsl3OC9Ab9G2MPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEtHxB0e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83890606A333;
	Tue, 22 Dec 2026 08:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEtHxB0e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5C311F000D9;
	Tue, 22 Dec 2026 08:28:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797928132;
	bh=nt1RpmdisYati2AIK79YfQPjQOBL/sDWU57Tl+lISZM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LEtHxB0eZuqAGwl2GojeRdSAp0REAEi61KpcOidWogql2QadblHdVEpvE0ynWWuh9
	 TKY2X7g/7NHHZ39+txi0T1BYJ0f6HzbnSfwnWbsjW7d9WmMF74gDoL3SqXB8ecHcbr
	 v8eCZFPTipi/jlEp3ttV0F7fWD2loN5kHMhzTLk+lkq8cyrkbxbmBR1hRlzE1KTPek
	 m/K2vM+dRnW9Us4B/ImtmNdvAGsueRK1AKMv6IPXc+u0ivxRkJYk5vEzz0PlvwTPTm
	 8a/R+CiwkE7JlWk73HxhaxRuZTQKjpeWCWwo8Gh+ds7BhhP/C7674AFbW24KIgRv2Z
	 22YwrpjK/dnEQ==
Date: Tue, 22 Dec 2026 09:28:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aiden Isik <aidenisik@member.fsf.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, devicetree@vger.kernel.org, 
	Peter Griffin <peter.griffin@linaro.org>, Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 3/5] dt-bindings: arm: samsung: Add lucky7 board
 binding
Message-ID: <20261222-lovely-impressive-malamute-8abe75@quoll>
References: <20261221-for-next-lucky7-v4-0-53db140646c2@member.fsf.org>
 <20261221-for-next-lucky7-v4-3-53db140646c2@member.fsf.org>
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
In-Reply-To: <20261221-for-next-lucky7-v4-3-53db140646c2@member.fsf.org>


On Mon, 21 Dec 2026 20:08:57 +0000, Aiden Isik wrote:
> Add device tree binding for the Samsung Galaxy Watch FE (SM-R861/SM-R866)
> board, based on the Exynos5515 SoC.
> 
> Signed-off-by: Aiden Isik <aidenisik@member.fsf.org>
> ---
>  Documentation/devicetree/bindings/arm/samsung/samsung-boards.yaml | 6 ++++++
>  1 file changed, 6 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




