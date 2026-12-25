Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798188928;
	b=pvwnn2V1EkV9Ad5h6P/gTallZ/EXMGJou7OV9FS4t0pLNGt+Gv28cExi6rj8FjF0KaYr
	 KDkJxRijM3ev18G3znCrr7PTQy4rjNqU1Tf9JHRIza0fLoRoe9NUH1fnuYA6gpDMDLYgd
	 lkTOZa2ICuHQ55WkkIta5pCKYk4YW/+GEXpyOci3pbUDAxSRa/tXuUOYcX+VDSqfsbRFX
	 3VGohYaej0u4VJ0Z91MHbOp2E2qvH5UWm2+H1x76Jf83iIoJnt8fYK+o9vRgKvd6IN/wI
	 6+DZwgbbC6QFvWlCwLtdAiTZRP98e6D7NajEw3+SEOmFJr1cREZJalLJeaBHJrz5CPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798188928;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=GR2XLc9/hoTw0u1e4hIEMI5641D6RaaFfe0FPoHqzkY=;
	b=0DPBK9yg8tMe4/pgadDZJGQtWF+5tHwBEMUhvrUEo71MZevUo4Gd2AAPjVoZKTi1AtJ0
	 hDwhstTYyHQFl+1taa7hPH/N5ziFLdQp2MFKXdhTnn8BsdcdMwAp6kFgANTlX0Hl+tuwk
	 sHRfk8qjDCRkPRbCJZZGlSA6cJZQBT1/tyPJVbpo4OThmZd8Fi9WW9+ahaSE4RHtJSSeA
	 sxDAuIg+tUtx9xyc6zU5BqNLM77pKSIzJ94xxGBJNfd/RRSnB0jH2ddzqlg9VF+HMJUeo
	 2tDLLJKE869scMU3rN9hSJ/P7kTtdxlqpzvx1XCAARtF7AJ5ck9qK8qsP8N4WmDpBaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ObpoEyvy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2074606A31A;
	Fri, 25 Dec 2026 08:55:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ObpoEyvy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A30E1F000DA;
	Fri, 25 Dec 2026 08:55:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798188928;
	bh=GR2XLc9/hoTw0u1e4hIEMI5641D6RaaFfe0FPoHqzkY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=ObpoEyvyEm6VRPEupajHulD8QWtt/xUCjYgjJQNkyWYt0tetPNYFKPrDulqKr96tN
	 IUCg3JH8h5IgoprIccQWHrUd67Ba1l4uowXFp4JwlkRGhXDEOEWrOoTlqtdNwD7DEl
	 2l493rw45RbcfPy5WIh8N9uzTkrzHNoE9oBEAuM+WIa9BSdhneGqZ5U7CrjeUnoo7m
	 l2jguLYrh4JIReW71bI+LVWM09tLaOn4e6YsqC5E9/CzfjyPwFaaaQzr0exjC7m3ry
	 iZp57CfGSU1mixw3QCTTfoM/ITp8uMfCNy51Ly5cTxsjyPCYBTAJIstF2JsN3KxGWb
	 /YI/Q8bJX3z/g==
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/6] dt-bindings: arm: samsung: add Exynos2400 and
 Galaxy S24 (e1s)
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Nitescu Ion Laurentiu <me@nyl.ro>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Linus Walleij <linusw@kernel.org>, Tomasz Figa <tomasz.figa@gmail.com>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-gpio@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <949198be008452dfc94595f9cbbf461a6dedd9b5.1798121855.git.me@nyl.ro>
References: <cover.1798121855.git.me@nyl.ro>
 <949198be008452dfc94595f9cbbf461a6dedd9b5.1798121855.git.me@nyl.ro>
Date: Fri, 25 Dec 2026 09:55:24 +0100
Message-Id: <179818892435.33409.7695376578219695679.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-24 17:06 +0200, Nitescu Ion Laurentiu wrote:
> Document the Samsung Exynos2400 SoC and the Galaxy S24 (SM-S921B, e1s)
> board compatible strings.

Recently, for Exynos SoCs, we switched to naming based on SoC Id, rather
the marketing name, partially because marketing names tend to conflict
with older designs - you are catching up here with exynos3250 for
example.

You also should update the chip Id driver in this patch.


Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
