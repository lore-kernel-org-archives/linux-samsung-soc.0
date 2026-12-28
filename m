Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436256;
	b=a5EiCa9tVNdOLQfXay7XCVnFBmpdAS8lSj/JCe+NruZjcjEp/4C4UH4r3pNL267nkjUK
	 hYevgLpfLeDDpHlGFXGKmE8EL7o6VcCBkseczkFog5zfOV2/vB0x6YKGsKDzp5w9OULme
	 uKkIfJ0GLszU2iWQCRb2WAAeGsbgnaZH0LEOV0+0GmDQ6F1Q8psq4u1w2qwGw5ttuO01a
	 EnHhn+WIm93Two+Rqrlq665eZD9V0fokfbQ0wWTC4XIKMRUpFNM5lJ//rwIvhVpU6yjkF
	 HP9xrsDShdSTKX60pcQs9YixiYM7mK/Kq5CX0PV1TQwZ5+6HwfluM3nsDZaNhkYeaog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436256;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=FcaG/+Dyae+owsolfI6jcp8/hgKLca0mTv91iE0hTTQ=;
	b=3lIVhOrEPwL40Zt8GNAq7hih0PmpOGX9j09W2ze1yYGAo9XOdoAA5PXEqyYMOSeAOf5O
	 S8zN79Sy+U5z0XJV5kQg4R+SaN/Uk7iVCab3qlgomjc4ghOWOG7iTQq15hK99tZgGbAY6
	 PCnDSC4N+t7Ez1DKb2S+X4ZiaBFUxWAyvtjiiPPLLD/z9lWN2yKkpqX33GhnfhrmVJ4pR
	 mLrqSwtIpHvOeL/WTlw2q6FI89nBA32YaX+xPGcIsri8+LS+wYqpauKrGcnO8OAksxL9h
	 xFHYVZPMnKsy6MfuUkfIVTlcW3p1lZXYZrN+P03U+Mt2vRUZdIf3YLLWzcPj0yOPd9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ag8GBvVd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C3DF606A6A0;
	Mon, 28 Dec 2026 05:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ag8GBvVd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 172D61F008B4;
	Mon, 28 Dec 2026 05:37:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798436255;
	bh=FcaG/+Dyae+owsolfI6jcp8/hgKLca0mTv91iE0hTTQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ag8GBvVdAUJzUTHvZt9EvDX3Q1vv2jbkOoH3d49SFzPpOiVd02Xx4Xk4lh+HlMRWt
	 uVHCCkBkghW1ustFyaItBkk+EG3nwECt3YQvwqVu+6uLX8XB8l/6bx0hK+hjAfAJ0d
	 jccWCyIBLtsg6b5I2+4x+OV4Mb/wm4YjLNdMSyibJ4b4+uar6TJYzOwEObMYvE0rAF
	 VSM+CIapKDojthPm4d0JhajPYkRMpBXIukpbcHXUHkBODGTjo/SPjlTH26S6oVc1X0
	 c3RHL1EbSbam7TgT/ohFfLWulkEMC7w4AqwxLlSmPJe3NGe73nLkwvy+1W/ds0ZwGo
	 mH8NQIIlhpcVw==
Date: Mon, 28 Dec 2026 06:37:30 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>
Cc: linux-samsung-soc@vger.kernel.org, 
	Alexey Klimov <alexey.klimov@linaro.org>, Peter Griffin <peter.griffin@linaro.org>, 
	Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Ulf Hansson <ulfh@kernel.org>, linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
	linux-kernel@vger.kernel.org, Tudor Ambarus <tudor.ambarus@linaro.org>
Subject: Re: [PATCH v9 3/3] dt-bindings: soc: google: gs101-pmu: allow power
 domains as children
Message-ID: <20261228-chamois-of-majestic-reputation-be2f25@quoll>
References: <20261226-b4-gs101-pmu-bindings-v9-0-838d7d490cd5@linaro.org>
 <20261226-b4-gs101-pmu-bindings-v9-3-838d7d490cd5@linaro.org>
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
In-Reply-To: <20261226-b4-gs101-pmu-bindings-v9-3-838d7d490cd5@linaro.org>


On Sat, 26 Dec 2026 08:25:12 +0000, Andr=C3=A9 Draszik wrote:
> Power domains on Google GS101 are implemented in the PMU and should be
> modelled as child nodes of the PMU.
>=20
> Allow power-domain@ child nodes (requiring compatible) and the
> corresponding ranges, #address-cells, and #size-cells properties.
> Conditionally require ranges, #address-cells, and #size-cells when any
> power-domain@ child node is present, and link them via dependentRequired
> so partial bus properties without children are also caught while
> existing GS101 DTS files without power-domain children continue to
> validate cleanly.
>=20
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---
>  .../bindings/soc/google/google,gs101-pmu.yaml      | 63 ++++++++++++++++=
++++++
>  1 file changed, 63 insertions(+)
>=20

My bot found errors running 'make DT_CHECKER_FLAGS=3D-m dt_binding_check'
on your patch (DT_CHECKER_FLAGS is new in v5.13):

yamllint warnings/errors:

dtschema/dtc warnings/errors:
Documentation/devicetree/bindings/soc/google/google,gs101-pmu.example.dtb: =
power-domain@1e00 (google,gs101-pd): samsung,dtzpc: {"$bytes":[255,255,255,=
255]} is not of types "null", "boolean", "integer", "array", "object"
	from schema $id: http://devicetree.org/schemas/dt-core.yaml

doc reference errors (make refcheckdocs):

See https://patchwork.kernel.org/project/devicetree/patch/20261226-b4-gs101=
-pmu-bindings-v9-3-838d7d490cd5@linaro.org

This check can fail if there are any dependencies. The base for a patch
series is generally the most recent rc1.

If you already ran 'make dt_binding_check' and didn't see the above
error(s), then make sure 'yamllint' is installed and dt-schema is up to
date:

pip3 install dtschema --upgrade

Please check and re-submit.

