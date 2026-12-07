Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796632689;
	b=nK+ZEOc3VA7BBFZD1n4Nr5QmjCCk/r7JCeyvQLlC74pwHhN4PbMJTPaWOc1QXFHBWok2
	 l02nB6in3E9pLctqfMqpk/ukIheEjFOjKOgg8SaP4RfiSFu2VXvoo6jpWC6EWZo8qrhJT
	 qX3hFuOP0/raWUwZw0ZsMloGyL18CHpEHa6LQwEA3HD1kqdpPrEU2ePPPImfXUeSTXMwg
	 hDODStBnInuPRV7+Mipq19xcjbSQIvGfyACFlFC/mBcwYNilWVuKgvnmw32FSiyiUqjMG
	 ILz/g3tXVLsgmjymVfyQKVeTvCNwwVPsZpGAg1wGSyztPsOhvT8Dp5GLHgIs316M7AQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632689;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=tHOf3MYMMsJGjzIO9LEya5VAZHOZbWqlRnJ9FszXpAo=;
	b=rJ7qOTskXf6pCnCWM906SNdEYkiEpP9FzIh6oI0QbsT5HbhVhcL4USqIloe8OS6Ixv1+
	 vsJnN52W3om4MaQq9p8TAL3mQjTcZf3hgPiegcazSC9g4BQQiQhgehdIgBbEuKj3745GN
	 JUntr3FiSS8fpk/niurApv/Ea837NRoHTrWx8ba+iigD8bJkxU80ctrLSKGXqkWInDktn
	 4WUVCH8pqG6yDSDhYZbTOTgFYGZtG4UX6PdAfipv09EtQ5281WZEcOrZZhVvFf1fAKa5u
	 ZBbMOEw0UhxyzuPYCe7VSO+Jag3NZAuw1YZ1ZulSs9rzpInuRglAbhe9Mj2x7jVUB9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=Hym4FkyQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.9
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011009.outbound.protection.outlook.com [52.101.65.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83DA5606A33E;
	Mon,  7 Dec 2026 08:38:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83DA5606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=Hym4FkyQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U67eXQQc0x0PU4ThZj8/HYcEaeypTau3rG7PwtouJyz/c5GiPQgbQ+nYZg67r3QdX+6xTCOYoxUt3WxiSjZMIugMo20WwA79OacKi+nPSBcG/kTW+lAxW9tm4coRHA8QZyCVMQXtXae9V4ytK5y+jjYP1rhbiEbPhtZqItzk1ycUnLOqbhGNJMajcoY+icAKIUCkgL0PMgRJU+cpwwmGtzN85thMlnNTA6m9i33WozcTskhhWOYXHRQbUxLCVkxn93OSZbR41ZvxWgXUen8S3bZR7GUz7f8lFeQBW5fldY1ZwUQiPa0RjqferTodkCq1SzJ1P/asLo7ADnPAOZknZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tHOf3MYMMsJGjzIO9LEya5VAZHOZbWqlRnJ9FszXpAo=;
 b=U0E3pp5lsIKTHnbQIDe6KDl5OsayH55pyD1qs7YgYrBHj2KhQCGxT4AN/WNbKB14RX/ce14tbh6YpdHuFBMW0pUwAmQKEqlgvL0HIrsAioNUUVbjO453C38/DyggdmfR8qzu4si8OEp4Lzz168l33rl1fQyGL8tqKvEDuJNJcGN0N3nH7OW4Fvv6hEsc8YdFtRv2LH1m+dPBgkUy/q3Zq2opKN6mKPOaT4Jlasq+mPMN9Fc1Yr6E529t2CJbahCXQ/8ymHpdmgVi127xJXfdHI9MuDD5CLHhxNB2QoH9xTJ3eMysYJuin3hYiYa80ftH1Bha8n4NjKx6/NGS4JD8fw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tHOf3MYMMsJGjzIO9LEya5VAZHOZbWqlRnJ9FszXpAo=;
 b=Hym4FkyQM/omhNkENmlNP3loaIbZzz0dzzYAn5zEmWrg5a1H9ivhPslOLvONA2Y76O9azsSkoGtmi8UjqeQGrzw+WhrBKkXSstWUwj+P050Xsooxh+Yl/79CCbX+p8WZt7bCEB9OPNoDSVbHRlk0F7bibSXY6/wcEdvNMvdfMZw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by DBBPR02MB10842.eurprd02.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 08:38:03 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 08:38:03 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Mon, 07 Dec 2026 09:36:21 +0100
Subject: [PATCH 08/22] ARM: dts: samsung: exynos3250-rinato: add newlines
 where applicable
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-exynos-arm-cleanup2-v1-8-d703c6e16ec3@grimler.se>
References: <20261207-exynos-arm-cleanup2-v1-0-d703c6e16ec3@grimler.se>
In-Reply-To: <20261207-exynos-arm-cleanup2-v1-0-d703c6e16ec3@grimler.se>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: kernel@axis.com, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Henrik Grimler <henrik.grimler@axis.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4187; i=henrik@grimler.se;
 h=from:subject:message-id; bh=1qxkRFsDdH8JXFKMIhAaAk8R7+9rV3sfn/6NEYOcGC4=;
 b=owGbwMvMwMW4gT3Pk7swMZvxtFoSQ7ZYgUZx9M8Fhf5mFjvq/hjt6Z5Yknw21qrcuT84PPuLi
 +CkLs9ORmMWBkYuBlkxRRades110zvlUyRXPjoLM4iVCWQKAxenAFxkI/v/mGPce65OMPfrC+xZ
 m2kzZ5bQ06NsL+Kjz2nzSr1lvLpfqSEqcaaZGqPVhcUT5ed/WxnxcZ1eRWnchhz7MIsM8wXTviZ
 M/NYzKSHQaKGDWYpL7MvZzy6IJO63ZFGSN2j7nGJyM2Bi9e48+7L3LuZvurl6O1n2fa00svyXd6
 PcUq7o7OLn1w2n7c9OZpXtnROVkiyRcnnt285PU9eF6t/JDE7INMj4Ne/n5PCg07EeS1tcFJvFm
 h0bFZtLUoyaj3/ZEXby0dtsz9eHmtaxpSfsknWas17KvObLlV3pWnbx115rf/Fhe29w3CNzHmNY
 UE2ihzuLm9TtSROPfzNzuHUkUiMhqC55+YwVdmJlPAA=
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: GV3PEPF0001DC30.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::117) To PR3PR02MB6107.eurprd02.prod.outlook.com
 (2603:10a6:102:69::13)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|DBBPR02MB10842:EE_
X-MS-PublicTrafficType: Email
client-request-id: ebf0b891-834d-4853-894c-27ca238a3670
request-id: d4cad491-92f4-414b-5bf1-08df543d682e
X-MS-Office365-Filtering-Correlation-Id: d4cad491-92f4-414b-5bf1-08df543d682e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|18002099003|22082099003|10067099003|56012099006|261021123027099003|261102123227099003|261021121427099003|261026121527099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	5cV3EIuKadsHaw9aEpyP6lpz2/ogZm5ASFuFYjfM3PwzSjXE7/WHJDwl5+qGvddO33zbwChVlXF1yt5M8jf9gW8N45HDcLMVWuEHt5UKVzPIaWjfzGkW+UMliimyA0JwmcBwC3woD7MBaeZ8fhU7uBncmRKNSI30f0JBdx2+1qyMj8ylMDaHYC4Xw8sSIwvxmOc3DrzI0Yfy1j3IquQMDKIv+Q0M119drC4g4S2TQB0GsPh/UiSPRDrALyOlDN+ptlMOhqBoCUnwCao/Vu2JDh+83WyU2r4+XpDeCWLOc7G6tVABHMGnaEAqrNd61KJe7xtkSNofi+i52p2sJ+qy/wsOKMqgmrMQ6y8Ku5a3v/HmSPKDcqUVZ9p+S6In44rTDKCKySQLymaO5lasXUCBEXTqHCBnVxhPKW1oGKu8HFr2/dlpHZRF6ewPnf5t8qekm6HUi7vxfD0IdHxUzuhKXVjjzZuKcBWAR2TVHziWL1LBmLBAAde6OXz4GwIgBNTOgpcfkMq6rCdnoksf4WEiAY5ucxIkCtAUD2q0A1dppY3R7iXQ5ibZCP4rycrDtHB97/u4k1RUNe6nQn9b/TiA1zghg7VkkdsMuicwy7Jis4t01GO1zT5UUdVuSNaFZOlY6oVovbcvV9WXsNLYUwPPciN+FjxQ2spOnYtN3YnL24w=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(18002099003)(22082099003)(10067099003)(56012099006)(261021123027099003)(261102123227099003)(261021121427099003)(261026121527099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?K2RwL09WZjVKSFdzWENGTXQ5NzVGYUdHOE9yWEg4MEFyNUcvVGJZT0lyNmRN?=
 =?utf-8?B?aUlFQzRqVmJGenkwMmszbDFkZDhkWFUyczlkWnVQZ1ZkQlRscmp6NkcwczVu?=
 =?utf-8?B?RjJpOXIyUlA5Q2dEU1ZiZTl0Zm9JS1l1ZCtiY1FZSlV5ZENpM0JJV1gxc2Zr?=
 =?utf-8?B?MmFwYnJSMmE4czRIaHhRa3NXMGZtc1dCYXlwRmZPWjlrcmwwZHFTZWcrOFc5?=
 =?utf-8?B?Ym9lMzNLbkJWRHc5Z3RuTHhJOVgrMTdhbUJPbkRaOXFERVdWb1J4SHZ1UTJJ?=
 =?utf-8?B?dDBodFhhTnIxeXhpWExjL0xGOFJNRlRLVTFwL2hwcDlQRGw3U0lMQ2orZkJP?=
 =?utf-8?B?L0tjYnJWUVhuTEEzVFdkeW5lcGdtM0Y4cHoyZDFkQ1I4S3RaWUJabVFzNGN6?=
 =?utf-8?B?NVd5aHhoTVNMZHRVSi83dVp0S0E5Q1dLTEp1dEZSRFlFYVdFMkFVa3crL202?=
 =?utf-8?B?bm15SEJ6S2JnMUsvaFFwYWFqS2tNUUdJVXhUd0dVdURKOTBVcTBXc0x3VnJ0?=
 =?utf-8?B?QVpoY09RVzJFNVVSTHhXUVpESXJ1aEdrT2dLd1pRNlhUK2VjSm1zNWNKUHlt?=
 =?utf-8?B?RStLLzVGQ2g4ZDBseEZZM2thSHhJanljZFBBTEJha0xKZDVZK2lrTURnc0V1?=
 =?utf-8?B?dnZON0huMzFPSVFFNFBkaXlXMElaZVJURU04ejlhbVR3eHB4NkJXQ1p0RHFj?=
 =?utf-8?B?VTR3dW1PM0Z1UkNwM1lXM3doZEhtVHFOdkxpNFlsWml0V01QRVpKZDNxMEM0?=
 =?utf-8?B?SS8rNjhhbkU0SnhPTEthYjdPMGlnS3BKeXNycFY3S0hzRjg1S3hCSkRQdFV5?=
 =?utf-8?B?V2VXbk5vaWlNY3NqQ2RrTU9ORnJzdXYveWxIL1ZPMEhDQ3F0WnhpbXBKM05u?=
 =?utf-8?B?RXdGOXBnaFRiWUFyeGpzR2ZoWjJ1YjhhWWExR2ZvYXI2dG5PV0hTakpZMk5i?=
 =?utf-8?B?VmlwcXNVTW82cUtmUXVnV09MRDBKY1hmVFdSQ0JNU2VLV0t2V2xkczFmMnZD?=
 =?utf-8?B?OE5qZHozc01KRG5lOTlGV2hzOXV0dnA5blVJWmFxZGdNR3liWk5IQVhQVCtC?=
 =?utf-8?B?ZTBBdXJIUVhCeCtxUjZoTFhSck1YbVUyV1lOVTQvMEVYWnVxY0E3aVhGanph?=
 =?utf-8?B?NWNBUVVDbjN0VzBRZEtxNzlIVFpaY3diUmVIdm9JQ2Z1T24yYXJJVytySlpZ?=
 =?utf-8?B?aC9KS2hmK2ZIMmU0SHZvK053VDBvQWJKQkZNVStIdi9DR3RQTFNMNkVrL2h2?=
 =?utf-8?B?d0xWYWkzUE1kdDY5SmNOMFFxM1hUTHkxOUVzWUNRRkkxSDRTUXRpQmRqY1Nq?=
 =?utf-8?B?SU5ZVnhsb2JxVlZ3aXlETWc2aU9LcDJSUGxQRmZDTklyVk1VMGlmZzREU3Rv?=
 =?utf-8?B?TGNoQ1dXb1BBK2hmYlRiZ3JzTElXNnR3YTNRMFd3Mkh2NDBGbXlrM0R1azN0?=
 =?utf-8?B?VCtkQnhrc0UyVUFIRHUrNzRIazhoTHMrb1V2cU9ZdHRHdnQ2OVNxMko2aWJN?=
 =?utf-8?B?MmlITktwWEVtZFNuUE91ZkxqeXkxeTB4WVA5Vjg1TmJxU2ppcW9nRzJZd3RC?=
 =?utf-8?B?MGhscTRSUllqblpZZWRqanVOMjJOVFIrNzBneU9JUzIvTDFFOVBJMkNhM202?=
 =?utf-8?B?b283N2djNWdpTzEvNkd4Mm9tR0lWLzZ5QU5KNkRKZnZlUVJWVWxHRVNOTFg4?=
 =?utf-8?B?b2VEY2Nqd2R5bGpZWHRCN3lEOFJaUjNxUW5vbFJpWnJNcFhQaTZhNlkxbWxN?=
 =?utf-8?B?UFJOek9Obmk1WEN6NDdHc2hXeCtxNGNybnQ2Ny95MzQ5bUxSd3Ezbk8xVTMw?=
 =?utf-8?B?WGNnckJkaUxVM3Q2UWZ3OE1sRHE5RWpHOHlibjJZaDllU1ZYNzNXTWZYcWdM?=
 =?utf-8?B?VjdPbDlManRENXpZdm5DOUNnVVk0ajgxMlFuYTVMQmdod2lUbU1XNDV5cmxP?=
 =?utf-8?B?YXpxaFNDTkt2ZXhneUNqN1EvNnBOcTdRY042aTJsc056ZWR2OHZ0UWZGTEpv?=
 =?utf-8?B?NmRTNWtSZ1VDMms1Wng1STd3SnA2WkgyT0NybEF3RFhsdXF4UTgyWGkxNWF6?=
 =?utf-8?B?QjB3TEF0S01WN1Z0RkdqWW1lV3BMK2huRlp6Tzk5QVFCTUJnd09mSi9XUE45?=
 =?utf-8?B?ZmxVS1ZqeTVsUzR3cGwxWHluejkvdmgrb3B1a1J5SnZNekppSXJzUjdDaXRR?=
 =?utf-8?B?RS9YblN2cit1MFY5QWJ2eTFuMFQ2RHp0MUpmbWluK3ZvbU1qVXMzdVpwT1N0?=
 =?utf-8?B?VkxZdXY0ZzAyVFUwL3dwSkVqdFhzSGtqRUZnVXlPYVY3MkNnNWZYdUVmT094?=
 =?utf-8?B?UHFTNXQzQm9IdkFNSTd4SDlDa0kxOUkzOFdvME5KTzBuTmFoSjdrUT09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d4cad491-92f4-414b-5bf1-08df543d682e
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:38:03.0343
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XkxNau94nEij7I6w1tsw9CfmN88aZENzdv4QL5YM3lUeFk5jYuyAm6H+zdBw2dP0W/fIe41aAtEgDwL/YXpi1g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR02MB10842

And move the status property last of the properties in nodes, to make
the nodes easier to follow. Fixes warnings from dt-check-style in
strict mode like:

  samsung/exynos3250-rinato.dts:131: [required-blank-lines] child node must be preceded by a blank line
  samsung/exynos3250-rinato.dts:143: [required-blank-lines] "status" must be preceded by a blank line

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250-rinato.dts | 30 ++++++++++++++++++++-----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250-rinato.dts b/arch/arm/boot/dts/samsung/exynos3250-rinato.dts
index fa983b732898..a4983961f6ad 100644
--- a/arch/arm/boot/dts/samsung/exynos3250-rinato.dts
+++ b/arch/arm/boot/dts/samsung/exynos3250-rinato.dts
@@ -78,6 +78,7 @@ extcon {
 
 			regulators {
 				compatible = "maxim,max77836-regulator";
+
 				safeout_reg: SAFEOUT {
 					regulator-name = "SAFEOUT";
 				};
@@ -128,6 +129,7 @@ map0 {
 					cooling-device = <&cpu0 5 5>,
 							 <&cpu1 5 5>;
 				};
+
 				map1 {
 					/* Corresponds to 200MHz */
 					cooling-device = <&cpu0 8 8>,
@@ -140,10 +142,11 @@ map1 {
 
 &adc {
 	vdd-supply = <&ldo3_reg>;
-	status = "okay";
 	assigned-clocks = <&cmu CLK_SCLK_TSADC>;
 	assigned-clock-rates = <6000000>;
 
+	status = "okay";
+
 	thermistor-ap {
 		compatible = "murata,ncp15wb473";
 		pullup-uv = <1800000>;
@@ -164,47 +167,56 @@ thermistor-battery {
 &bus_dmc {
 	devfreq-events = <&ppmu_dmc0_3>, <&ppmu_dmc1_3>;
 	vdd-supply = <&buck1_reg>;
+
 	status = "okay";
 };
 
 &bus_leftbus {
 	devfreq-events = <&ppmu_leftbus_3>, <&ppmu_rightbus_3>;
 	vdd-supply = <&buck3_reg>;
+
 	status = "okay";
 };
 
 &bus_rightbus {
 	devfreq = <&bus_leftbus>;
+
 	status = "okay";
 };
 
 &bus_lcd0 {
 	devfreq = <&bus_leftbus>;
+
 	status = "okay";
 };
 
 &bus_fsys {
 	devfreq = <&bus_leftbus>;
+
 	status = "okay";
 };
 
 &bus_mcuisp {
 	devfreq = <&bus_leftbus>;
+
 	status = "okay";
 };
 
 &bus_isp {
 	devfreq = <&bus_leftbus>;
+
 	status = "okay";
 };
 
 &bus_peril {
 	devfreq = <&bus_leftbus>;
+
 	status = "okay";
 };
 
 &bus_mfc {
 	devfreq = <&bus_leftbus>;
+
 	status = "okay";
 };
 
@@ -217,14 +229,16 @@ &cpu0 {
 };
 
 &exynos_usbphy {
-	status = "okay";
 	vbus-supply = <&safeout_reg>;
+
+	status = "okay";
 };
 
 &hsotg {
 	vusb_d-supply = <&ldo15_reg>;
 	vusb_a-supply = <&ldo12_reg>;
 	dr_mode = "peripheral";
+
 	status = "okay";
 };
 
@@ -234,6 +248,7 @@ &dsi_0 {
 	samsung,burst-clock-frequency = <250000000>;
 	samsung,esc-clock-frequency = <20000000>;
 	samsung,pll-clock-frequency = <24000000>;
+
 	status = "okay";
 
 	panel@0 {
@@ -259,6 +274,7 @@ i80-if-timings {
 
 &gpu {
 	mali-supply = <&buck3_reg>;
+
 	status = "okay";
 };
 
@@ -266,6 +282,7 @@ &i2c_0 {
 	samsung,i2c-sda-delay = <100>;
 	samsung,i2c-slave-addr = <0x10>;
 	samsung,i2c-max-bus-freq = <100000>;
+
 	status = "okay";
 
 	pmic@66 {
@@ -595,6 +612,7 @@ &i2c_1 {
 	samsung,i2c-sda-delay = <100>;
 	samsung,i2c-slave-addr = <0x10>;
 	samsung,i2c-max-bus-freq = <400000>;
+
 	status = "okay";
 
 	fuelgauge@36 {
@@ -629,15 +647,13 @@ &mshc_0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&sd0_cmd &sd0_bus1 &sd0_bus4 &sd0_bus8>;
 	bus-width = <8>;
+
 	status = "okay";
 };
 
 &mshc_1 {
-	status = "okay";
-
 	#address-cells = <1>;
 	#size-cells = <0>;
-
 	non-removable;
 	cap-sd-highspeed;
 	cap-sdio-irq;
@@ -650,6 +666,7 @@ &mshc_1 {
 	bus-width = <4>;
 
 	mmc-pwrseq = <&wlan_pwrseq>;
+	status = "okay";
 
 	brcmf: wifi@1 {
 		compatible = "brcm,bcm4334-fmac", "brcm,bcm4329-fmac";
@@ -664,6 +681,7 @@ brcmf: wifi@1 {
 &serial_0 {
 	assigned-clocks = <&cmu CLK_SCLK_UART0>;
 	assigned-clock-rates = <100000000>;
+
 	status = "okay";
 
 	bluetooth {
@@ -682,12 +700,14 @@ &serial_1 {
 
 &tmu {
 	vtmu-supply = <&ldo7_reg>;
+
 	status = "okay";
 };
 
 &rtc {
 	clocks = <&cmu CLK_RTC>, <&s2mps14_osc S2MPS11_CLK_AP>;
 	clock-names = "rtc", "rtc_src";
+
 	status = "okay";
 };
 

-- 
2.43.0

