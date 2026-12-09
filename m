Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796801691;
	b=yw4HDj5y15F7CR1hCKmkYcxUR4C8djlDhccPo6HHRZxvYOtYOTvfTHSpb1Rz0daqGZM2
	 a5jm4oT2sDQeIXP7wm+fGJ/GrRZE2zMp+5K21G90uPbjfN1Td8H8U+PMSjtbrw9PeTYM6
	 vg18/Vwqx8T2rClVi2YXd2kBv7027Rn1G3dEpb7uIVQliZmubVZiclhaslIGzMc3SMT7u
	 zTVd7v/uthisWEa3Po4MgS6FLa4mjICCNggJ4gpAAv5h/JRvyNcXpvndAExCa04M7DSyB
	 Q3pfMDCK+gbCF5OGOrtxM9RwEi45lOcRL2O506Ibw2qyl9YkGOVDM3aInraelTwdchQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801691;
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
	bh=Bu73k5R2qx2271HEH5d14oSIIRjbZKw3HTkCsP0dBhE=;
	b=1wgd+8SZWQ/pfH4rISgbyzsB38XjVuquvsjQlWgNVBdA0aR78s0pAUvChxLjXMtY3knh
	 ctJDxZDRCGs2igjQcugPqUimwW99IyxMk+t6drjZ2wLk0i99fBBh53hqhxg3dXc4dhC4r
	 +fC2YG5lssoqSgZPz/dpAnbd5jlxTjc6dwtzVkAqo7BRya22B3lQeITb42sdIrTKeRnOk
	 Lyr1NOvk4VoBzdJYpPiYlTj9/+QBZ/J8ceTFaWhsDacWPvXOl+y5vp6mH5chDUNWA5OuF
	 untYQ8ggUgNgVSg4D5n2s+XWHK5e22qfMjv4A9kHZoOas07noPt6X16cve/LbKCyrjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=ZWDYI7fo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.42
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013042.outbound.protection.outlook.com [40.107.162.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00CA060A6F64;
	Wed,  9 Dec 2026 07:34:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00CA060A6F64
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=ZWDYI7fo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vKXZy3gsx1WeoZrj4IOVXpVIcQpKMnovpPgTJG1E5Xhly0Yoi9ncpBFh+mobZbM2IVgoNc9Lf1WsOuMPGGPObB/HqIFvZbC9y2UYeCOgxD48H1OtwQU7ATh/Kac/FCzcSIkKKfXPox9YOXKRLU8Q3aahf7f53LJ/IMOxPcbLuqcoAVo3N7AhbhZAGv/hvmlJR3csyI8JolvMoixjoqJmC06UCQ+cGGfY4GPg4uErFiSKiBzmGzsgEvAh1296AeuDc1YxtNzIeqJ8/wbwjfRcDVbaChmd6Vvvx6tPwux634iTT+w3FTXc/+xihCaILR1YTpcULRWkBJQ/m9TQH2GNcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Bu73k5R2qx2271HEH5d14oSIIRjbZKw3HTkCsP0dBhE=;
 b=gNJ46GnC5/14/eJzU8G4g8xPE3IFSaC4+4Wr0gPub2Q96IBSlw/cBk5qwnkPp44Ht8iOQKQOQ4moWNESI2sb6YYIOmVZd+aS+XVSsuLmtAPXf2HdOuDWUSa+/B2VqgixZrtISBWDoW4K3ZFt2coWGt3i8fV6vmrLIKvpEU60WKO8d5/ln8imWRypNbaKHvIThD80yZXwgssqeBSE6HLAmMCISMdEEBG6+HB62NJDsQlqg8NW87zQ7whWyPnxmVKWQG2Neto4VX+Sq82c04uIpxlItbavvRoozwyJxygfXTBcN/h2IomyDm971ESMdbJmR4gchmU9cHlRnN87LJBAAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Bu73k5R2qx2271HEH5d14oSIIRjbZKw3HTkCsP0dBhE=;
 b=ZWDYI7foF3aH7QayW7qCxk6r5MJbFpjHs7KpK7o3qGu2olx0OkdGJdo/1E/cypVe/YOQYgw5hafirIS6jZlMqHgrkMa4MaFERpYyyjvSw4X+/BIItVTfvFvW2jVY2uc6m9cNwYfGB/RSiH6FJ5OsE2h71+0Vy+oQBXNcfHJnpkY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by GV2PR02MB8625.eurprd02.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 07:34:46 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 07:34:46 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Wed, 09 Dec 2026 08:33:24 +0100
Subject: [PATCH v2 21/22] ARM: dts: samsung: exynos3250-monk: sort
 properties
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-exynos-arm-cleanup2-v2-21-7c2183eddaed@grimler.se>
References: <20261209-exynos-arm-cleanup2-v2-0-7c2183eddaed@grimler.se>
In-Reply-To: <20261209-exynos-arm-cleanup2-v2-0-7c2183eddaed@grimler.se>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: kernel@axis.com, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Henrik Grimler <henrik.grimler@axis.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2986; i=henrik@grimler.se;
 h=from:subject:message-id; bh=eF2hoeRJSilWaUUmovUIkDlqeyEMYm9b8NwoLeTkdeg=;
 b=owEBbQGS/pANAwAKAbAHbkkLcWFrAcsmYgBrGQR0Ck0FmNeSuu+fxXuvHLSKIHl5nHnjRYWKt
 huN2z37al+JATMEAAEKAB0WIQQsfymul4kfZBmp4s2wB25JC3FhawUCaxkEdAAKCRCwB25JC3Fh
 aygoCACZJBiOuIAUjh64KokWm5Fou1ugpR94bS0WBQrO5fUy228HtgpWuqBGCokhdMeI6yBJp5I
 J7mJ9QqeaghXDp1UE96+PwVk2+7qOy/+oBlSWiRarUF9dYcThA6iu8pnYn3Nvm1tLuLcOiaBzsk
 IDAE3QTy6DgfiAgZ0L9LeobQbRnbkKHl1EbspBZ6zYq+s12FMXZDZsTLFMwUNgPZNu3/uNcP9q0
 C+1ed0W5ZWrWEXWhp6w0y799D0SJT4gVH5WyWjA27OoWZnuuyUz/Ig3e0M1yA1MhvkhTvYz3jGW
 mAQ/9NVXzwC1jICioN3zFTa4UM3+8QZPcnyqhPFCN8Q2UqKX
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: MM0P280CA0078.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:190:8::13) To PR3PR02MB6107.eurprd02.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|GV2PR02MB8625:EE_
X-MS-PublicTrafficType: Email
client-request-id: ef771fbb-4ddc-480f-81bd-ea4747ae9b30
request-id: 567c2826-37ee-4d4a-c507-08df55c6e5e7
X-MS-Office365-Filtering-Correlation-Id: 567c2826-37ee-4d4a-c507-08df55c6e5e7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|56012099006|11063799006|22082099003|10067099003|261021135927099003|261021123027099003|261026121527099003|261102123227099003|261021121427099003|261009223027099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	G2YLcD6jDGIcYEJ2Va3SsfnUHeYQDkOWSxd4NQDk3p3+RUE6iBtpjfZf1RUVqjoGnItvDqMD/pm+nbqSs0faASJ+Cfw5MqMwciy2dHB7mVu+KGGYGTqY3qXp2akjAHLqpVDpiryW1G3DPLlI0H95ueQ9fuFqNS7IajvZMHeqpQcij3Y8oV5aw+2zjyBizfoLDwV8TE157gVr+5d12XzfWpWwSefqdBJ7KJZfqgCDFX5V7FAkz4LPg0XlDvz0wvKaeKfzCH+wu6pQjnzbHgx/sj0i4Z1/OXP5mlRtnt3k9ONZA1673BpobI87C3EfTzartCroKH/3rONj1PAcXmM6uEPK+733XxzinVMmUqZyVGaedsW4tHaqE7OJsLHv8R7MKCTr2UIYRNr3nd6JUYwjUMLvRKGJ2xqMAbhntK+rBzvmfDUpA6RBlB6U4Vu9tud2yR/gk6hJmWM9I7mIlNi91SrbBsXrIXIAh0n2c4X9cp+UueMiNvrVWK7dBqahjDrsTd2CQYAlN3UwiwOYUiodkMw0kVdyfLqxE5FvMTf4Yhlcff5bc/DmsgtGlAG8x6zH3pnAsToE4/7cD/Z8HNrI6z0ZwO17F4kGeWKevLTBr7YNpFpD2gnyOjCKe/wPAmFTkedNeWw+/cX4N8YXmGwZ7zxoJh+f6nD1M1wgqwtBjQg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(56012099006)(11063799006)(22082099003)(10067099003)(261021135927099003)(261021123027099003)(261026121527099003)(261102123227099003)(261021121427099003)(261009223027099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NU1EZWFYYkVZeHRIb0Uwd3NEVC9VN2JvMzVZc2VYQUh2UW1xUWlCeEEvVUFO?=
 =?utf-8?B?eEozSUl5azNhOVkvRUcwbUl5NDJTc2liQnlId3l2WngvOVFhNzhESGxXQURP?=
 =?utf-8?B?NitJaW5EKzlaaGdVMTFKV0R3clJzMGhyOUhITVRLVjNwdGdUQ2IzZVRUT3A2?=
 =?utf-8?B?SXRyc1F0MnJUR0EzLzZaM1hNSmdCR1A1VUJzN1VvejE2ZzZMOGQyMlBIWlVN?=
 =?utf-8?B?elRPSzIzYWVFQXppWE5WUUR6SW5UYjc2OHRPQnhlY0FiZEl5cDdTQlVKdnNJ?=
 =?utf-8?B?Q3F2UnlMRjNvSGY0b1dkb0dqNlNPSzZ5eU9aUktnRmR5ejdTS2FISzkxTy9E?=
 =?utf-8?B?SzY4WWh6Y2l1ckh6Zzlnb3pxTVVzS1NkZ0NKTGZWZXVOVktUSmFMRWxzc3FF?=
 =?utf-8?B?MjhQR2Y3UWcwdVRJZmxvZk53cW9BYnpBekZHcWhNcW5mWE5HdGI2UEw1M1dp?=
 =?utf-8?B?RzBTY0dhZ29GVUVsanlCbG9CRGRXc1QzVDRaaXhCaHNvbWlMTjFyMXZHazlR?=
 =?utf-8?B?bE96RkltUS9HYlNpWjd6VXAycE5EbXZWYkwrUTE3Y2ZwcHpkdXRvT29GN3VS?=
 =?utf-8?B?eFNTaDN2QXpLTkw0TFRiaUxHQUdLUzMzUkd0UDhlRjVGcmZVS1BSc1ZEaVhm?=
 =?utf-8?B?bDd6TDh4QmtyYzdOUWtKV2tYSS9TSWtTbVdDRkNoVlh3aG5xZGtxMW94cVlu?=
 =?utf-8?B?REhhZ1RuN3doZFRKclNFWlBIeXVHT0h3YVpmc1lFbjN1OHFZdUlDSE9rL2Vo?=
 =?utf-8?B?d3g5WGZ2ZVlSVHVBblNFSG5tL3Z2ZEpCdFJPOUc3dnB0UVRoR1U4S2pNRlJy?=
 =?utf-8?B?dHEvUS94OVl0OWdCQ1lqUHFyUVAzMmdoWEVCMnBQOWJOdVRFMzNVdEpBWm8v?=
 =?utf-8?B?Wi9FQndvZ2EzcFVkQThMTTdURXFpN2NINWFsSkliQWM1WU03TXZ0ODRaUkNu?=
 =?utf-8?B?YnBlV1ZKNHVCSG9memVqY1RaekNhMTkrVkNwVURVVHluenlGWGJaN0lCaWdF?=
 =?utf-8?B?Y0pVYlFRdlhuSHY3anYxTTVxTUlYNUR5S3hGN3kzaFFHSEl3QkpJdmNoeHYv?=
 =?utf-8?B?QUxlS0R2bFBVQVBOc2ZpREw0d0h0SXFCZHhXQytWb2JvWXhtT2VrcWFiTXRJ?=
 =?utf-8?B?bldleDFtSmRzakVURkp6ZkgyMWE4YmpvZW1EY1JiaGd3SUZWMjgrNkM0MGhX?=
 =?utf-8?B?eUxXaFZ3Y3IvR3hxb2xva0ZCOVhxQVZMN3drRFFINEZUUkhadVNPSUcwc2VN?=
 =?utf-8?B?UFBlREt3SElVRXhzVTFjYm5xRXk4akVkZDJvQWtYTC9hQ1Q0SExvV2hpUnJO?=
 =?utf-8?B?ZlorZVU5TzlZbEdNZ2Uzd3M2N0JnejhycEdjb1J6TzFrRGNxMzJuODdsOG0x?=
 =?utf-8?B?ZTFWRFVtSzc1QTRNNE1TUFM4NEV2NmJOajV2Sk14T3MxcnR5V3VVdVlnOVhX?=
 =?utf-8?B?eEVQMnBqUWNMSzlRa1FMTlRBY2dzODBkbUo1bnNlalF5dlI1RjV1TTJCb2NX?=
 =?utf-8?B?bTcrUEs0M2pqS3JiT1VWWEJBTU9EdmNEZ3h5S29wRGRvdmlIWWIrUWJFTlBB?=
 =?utf-8?B?dVMrNXNFM1NObU1NZ3ZtWXU0OEc4M2J4amFSdE16Wm1UbENBSlRscHBoekxV?=
 =?utf-8?B?U0hqdmFac09Hd2VhWEVBSmVZNnFYdGw5QXJ4eDVRQ1FFcGJXdWFEWk53c0Y3?=
 =?utf-8?B?bXB2UnI4WDQ0NHR0TTdJZmRnOS82UzJPTEg3SU1LVTkxSUZaRGYzNnJHV1k5?=
 =?utf-8?B?RmpNWERTVUY1OTFXYkVWc1Ayb3lsZUFVY2NoQ3ppcnM1aU1GcElyQ2tSSzZy?=
 =?utf-8?B?YzRQY2RVTFRQdDNGRDd0S3hseHNzc2lvM3RseUpsdC9vdlduYnJYYUhaRTlX?=
 =?utf-8?B?cVBOem9IVDhFMitHQ25aY2EydjVBRUxIWjdmMGkxQm0xUk5MWmFBVlF5dVdE?=
 =?utf-8?B?c3NDU2VKdTRHRHVBMnBUWm1VUm5lQ1Zsdm1jMGJIV1BVT3VKajZSVkF5Q3FL?=
 =?utf-8?B?VWhncVBwRmY2Q05scWE4cW9LaktHNGVXbnJlQ2JSN2ZYdnhjVk52R08xcGZV?=
 =?utf-8?B?bzBIcXRmdTlmWm05NUp0UHlocktCK2FBUy9xTE4vT2VlR3plZjZIb2ZZZkRM?=
 =?utf-8?B?MnN5MDJuYzRFa2hjc3ZwRXJUdEY2ejZjMzNNcyt2K0lkL2NxVGdPN3hGd1Q4?=
 =?utf-8?B?NmJzaU4wUEVoOWVIWDl4aXovOTZGc3B2RmhXNjFONHVVaHdDQ3pjd3NaSGpW?=
 =?utf-8?B?am5rS0FoV3M1d25JU0FXbTdMQ1VxdHpEVWRTNkF6cC9CTzJxUnVaT3h5Z0JE?=
 =?utf-8?B?ZWZaY0RRVFVlTitTWnZOYmErbkNUM2Fldk9nMzRPNGdXZTJoZHVFUT09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 567c2826-37ee-4d4a-c507-08df55c6e5e7
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:34:46.1756
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JZ86N097EnKjgfpeVcqgePdG/AdZ36sERyreWdneS6o7fSwmWvheTbuC7eGybgOo11hF+hdwbggeGJYjl4g9mQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR02MB8625

compatible and reg should be places first, the vendor prefixed
properties be placed last before status, and the *-names property be
placed after the properties they describe. Fix it up, to make the
nodes easier to follow, and to fix warnings from dt-check-style in
strict mode like:

  samsung/exynos3250-monk.dts:433: [property-order] property 'reg' out of canonical order (should sort before 'interrupts')
  samsung/exynos3250-monk.dts:456: [property-order] property 'pinctrl-names' must be placed after 'pinctrl-0'
  samsung/exynos3250-monk.dts:456: [property-order] property 'pinctrl-0' out of canonical order (should sort before 'samsung,dw-mshc-ddr-timing')

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250-monk.dts | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250-monk.dts b/arch/arm/boot/dts/samsung/exynos3250-monk.dts
index f4bd6b251d0b..d4b6dd26c2aa 100644
--- a/arch/arm/boot/dts/samsung/exynos3250-monk.dts
+++ b/arch/arm/boot/dts/samsung/exynos3250-monk.dts
@@ -40,10 +40,10 @@ gpio-keys {
 
 		power-key {
 			gpios = <&gpx2 7 GPIO_ACTIVE_LOW>;
-			linux,code = <KEY_POWER>;
 			label = "power key";
 			debounce-interval = <10>;
 			wakeup-source;
+			linux,code = <KEY_POWER>;
 		};
 	};
 
@@ -65,9 +65,9 @@ i2c_max77836: i2c-8 {
 
 		max77836: pmic@25 {
 			compatible = "maxim,max77836";
+			reg = <0x25>;
 			interrupt-parent = <&gpx1>;
 			interrupts = <5 IRQ_TYPE_NONE>;
-			reg = <0x25>;
 			wakeup-source;
 
 			extcon {
@@ -206,9 +206,9 @@ &i2c_0 {
 
 	pmic@66 {
 		compatible = "samsung,s2mps14-pmic";
+		reg = <0x66>;
 		interrupt-parent = <&gpx0>;
 		interrupts = <7 IRQ_TYPE_LEVEL_LOW>;
-		reg = <0x66>;
 		wakeup-source;
 
 		s2mps14_osc: clocks {
@@ -428,9 +428,9 @@ &i2c_1 {
 
 	fuelgauge@36 {
 		compatible = "maxim,max77836-battery";
+		reg = <0x36>;
 		interrupt-parent = <&gpx1>;
 		interrupts = <2 IRQ_TYPE_LEVEL_LOW>;
-		reg = <0x36>;
 	};
 };
 
@@ -450,12 +450,12 @@ &mshc_0 {
 	clock-frequency = <100000000>;
 	max-frequency = <100000000>;
 	mmc-ddr-1_8v;
+	pinctrl-0 = <&sd0_cmd &sd0_bus1 &sd0_bus4 &sd0_bus8>;
+	pinctrl-names = "default";
+	bus-width = <8>;
 	samsung,dw-mshc-ciu-div = <1>;
 	samsung,dw-mshc-sdr-timing = <0 1>;
 	samsung,dw-mshc-ddr-timing = <1 2>;
-	pinctrl-names = "default";
-	pinctrl-0 = <&sd0_cmd &sd0_bus1 &sd0_bus4 &sd0_bus8>;
-	bus-width = <8>;
 
 	status = "okay";
 };
@@ -489,8 +489,8 @@ &xusbxti {
 };
 
 &pinctrl_0 {
-	pinctrl-names = "default";
 	pinctrl-0 = <&sleep0>;
+	pinctrl-names = "default";
 
 	sleep0: sleep-state {
 		PIN_SLP(gpa0-0, INPUT, DOWN);
@@ -543,8 +543,8 @@ sleep0: sleep-state {
 };
 
 &pinctrl_1 {
-	pinctrl-names = "default";
 	pinctrl-0 = <&initial1 &sleep1>;
+	pinctrl-names = "default";
 
 	initial1: initial-state {
 		PIN_IN(gpk2-0, DOWN, LV1);

-- 
2.43.0

