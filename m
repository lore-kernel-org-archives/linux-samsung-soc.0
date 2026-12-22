Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928115;
	b=RpRKp2JO3iKg3sKzpaAIqg7Z9v2yZ9/FW2ZDNlol1gXtTyBAYmMPyqa440mr8VyDAqr2
	 4cAWiAYSDGAIwy8rSeFNFKCj3FqwHz0MCh3vC8vxk05VHqh1QIqi0GpX1YQCjR6KOaLtw
	 DpPVsaQRfEpiThnYgZAyKNJfRpa/MkWN5Tc6L9wm4+DzCHATlh4upRwPlT6HRzR6sHml7
	 Ix/g9tTipwUQwEcxvwvnmeh44WoLbL5DLvWiGL9NQ5emMqp/Eymai7+I7E/jLPxaMEWaR
	 gnpCB1BowqKmLUNBL5TDyAZoSBv/uR9/Q3FUMaEh0Cfh+hKu8OQC1xKHEdUFb67cZNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928115;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7FpEZEhKygWc+ivpFNQ0M6CxchLRVKfuZE2l0+RjZuw=;
	b=ZkG8l24L8bhjtcPJ6KYT7l9NXQjk73Os4WRtwUuVWzjeWPVDcDWcVBR8XN8h/9J/fY1L
	 gdbKUsGoDmnRGTGL7NuPc325QblJVHmds1syM4bXbQ/LjTG4OBgpDcJVv9T4FbiTauEye
	 9W3RN8Au61uE+d4jLuKMMvyP56PkQqzJCie0fL4PuI+TAtofQbXkrMOQSw30smoJ1N42D
	 PVIoS5qNChdxonEB5uZKbp52MlBc41ToHjLZWa7k+o7NlvS1+Wlbm6WJXBebcmqzx3uZI
	 fioOilRHxdIZx7ywVvSAKy1y2kyIC9A1hqjaGWSHyFX/1NZDfsadoC0+krB4NMe0kZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IAJifrF9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACC2606A31A;
	Tue, 22 Dec 2026 08:28:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IAJifrF9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0D421F000D9;
	Tue, 22 Dec 2026 08:28:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797928114;
	bh=7FpEZEhKygWc+ivpFNQ0M6CxchLRVKfuZE2l0+RjZuw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IAJifrF9Hu4+bH7HX6lG046YWaIGOu1faAewaFSckQYIwoQNlGM/HOGJDzlvs6Vs/
	 W7QZ1AVN4QDhk9oix3o4Xqmg67Vzssm/2aepXN0BJtBdC0Nqo4La0OaSG+d7LFjjIQ
	 TfBVcUibnzXkQ6FYZyM3i1ViAbAxN1FzQlK9/RjmKsQO76SP2W3VslwKrwBVBX+E1Z
	 58SKVn5AaSaEiC/NRPl/YJzfuL/hAafUbSMhv7zhIAD6/7W9YtWh8mZo453DI472zq
	 6vu21Wf2+hSeX9KpPPXVwWhRQVBYRjlqWVdi/xTOU5Afu4Yt8NoAV6+OnCTHrRPZEn
	 1hkHLl3GIzYOg==
Date: Tue, 22 Dec 2026 09:28:31 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aiden Isik <aidenisik@member.fsf.org>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/5] dt-bindings: soc: samsung: exynos-sysreg: Add
 compatibles for Exynos5515
Message-ID: <20261222-weightless-vague-robin-d2ec7a@quoll>
References: <20261221-for-next-lucky7-v4-0-53db140646c2@member.fsf.org>
 <20261221-for-next-lucky7-v4-1-53db140646c2@member.fsf.org>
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
In-Reply-To: <20261221-for-next-lucky7-v4-1-53db140646c2@member.fsf.org>

On Mon, Dec 21, 2026 at 08:08:55PM +0000, Aiden Isik wrote:
> Add Exynos5515 compatibles for the following sysreg controllers:
> - top
> - peri
> - fsys
> 
> Signed-off-by: Aiden Isik <aidenisik@member.fsf.org>

I won't take these until merge window finishes, so to clear DT patchwork
backlog:

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

