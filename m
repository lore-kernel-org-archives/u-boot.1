Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C7D6606A320
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 09:46:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iP3L5Rmc;
	dkim=pass (1024-bit key, unprotected) header.d=prevas.dk header.i=@prevas.dk header.a=rsa-sha256 header.s=selector1 header.b=bBXZbDdP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CD44440EEC;
	Wed, 16 Dec 2026 09:45:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rEtZHNulMVub; Wed, 16 Dec 2026 09:45:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 15F5C40EE6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797414359;
	b=PtICbVcEKwZeM1pu4liVVM8DEgvT09rY8rwz4y+B1m7i24dR2FQBzkF/37ObPTIZNrm8
	 BgRD71LBb08ypqxcxdrov3OyOCdecUPRkSJV3Z90zrs0+cpvfPAqG9NGmacXknu+e8yoV
	 umykGvX26kOBBtByybC9NAgMSAlnWGgX/6GrhJvtrwSP6OUzzDwP0FxVe7qNT4TMhnCrx
	 wP3CdARB+YdhIsPrxCJW0lT98oQLZ9QWTHwAYl79vr34+QwM5WXxBBFmwp3ZrTOvyJFhX
	 xpDQwkvxRyGEXB4Xnm+m2RV8aOCuv8R8Ce1txoxR/l6nCsFn9h682a75wpQCalcnbZA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797414359;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:In-Reply-To:
	 Organization:References:Date:Message-ID:User-Agent:Content-Type:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=sQfef37FHjediBuADJMQXX33idubS2eg2gyG5TLNhRA=;
	b=cTETy2k/Uk5tE51VV1mHoISkDskC8cF/VzUIIXWXGUDgRIJ5Oyyy7QIaAn10meqDhKm3
	 vIBOT0pHPdusnJwgDJPIUQ3YtalzMMoJhQOGfKVh3vL9qTki9pHvwTYCvYYBI4oNOeGXG
	 3dIqCmfb/6NUcH7wa519FggjJ63m8ifxtznbu4lpgDgVMlgp4JkICU63/XlJupM6ht7W/
	 9MUNvrIEZ/7P4OtOdntx7V3+vGpLhwRb1c0b8fOXqO0tjz3+LvWpwvWKtkS7lcdKyObkY
	 j1Qv1bs1+UyQ/CunRB2WVQausrIvNpGT34/KYQCmqVLlt6TekCw1JVaOS/lSAaDOWtA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=prevas.dk;
	dkim=pass header.d=prevas.dk header.i=@prevas.dk header.a=rsa-sha256 header.s=selector1 header.b=bBXZbDdP;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797414359;
	bh=sQfef37FHjediBuADJMQXX33idubS2eg2gyG5TLNhRA=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iP3L5Rmcf5kdTGvnrX1rah17OQX5uUWMasYii1gp1gu4GhSusUwK+C8ZadMAErz9B
	 HMZ2/9ZlU/Zz9f7qw2E4GNVTdOjiO2nHzYNH1hrYkUo5CH7hb1ES8MInJf9GyF2BoX
	 VcWmAgT34Pq/sUDRHl900XlAtZDrY0EJ0lex0FQBMqlJLh/9mXdNBD5aMdhkcmS3nj
	 O1wZ83+pJUob+zoKGkcBPyltMtWFJocYJTV56YlbNQI+q0n4Hir7Ur/Vb7VR+NZDuk
	 050+mdtThxSkGZgy7z+jeFtRU7V+7s0E2DP9aqOWYL3TH82SD43segiR+P5BA2Asyw
	 Y9p2bSxYUcrtA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 15F5C40EE6;
	Wed, 16 Dec 2026 09:45:59 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A6F12111
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:45:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8D25F40EE6
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:45:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eR6fBN2WZfqV for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 09:45:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7240C40ED0
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c202::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c202::7;
 helo=gvxpr05cu001.outbound.protection.outlook.com;
 envelope-from=rasmus.villemoes@prevas.dk; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=prevas.dk
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=prevas.dk header.i=@prevas.dk header.a=rsa-sha256
 header.s=selector1 header.b=bBXZbDdP
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c202::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7240C40ED0
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:45:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=prevas.dk; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sQfef37FHjediBuADJMQXX33idubS2eg2gyG5TLNhRA=;
 b=bBXZbDdPEmhCy99msVQyTq1ZxNH51O22kE5T/MUsjTSFFzUgFTqK4cQnIHeytd1nF+hCJvnsPyvbW6ZgH1Y8NIQ8uU4y1SCGn9Ahv0CimNEQUBJRnZBWKbbnHPglzTAaW4AxPj/riOVhNm2XwvvmZZqeVZJD0Hqyo8sZeya2pFo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=prevas.dk;
Received: from AS5PR10MB8243.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:681::18)
 by AM0PR10MB3234.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P;
 Wed, 16 Dec 2026 09:45:46 +0000
Received: from AS5PR10MB8243.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ebc6:4e0d:5d6b:95d8]) by AS5PR10MB8243.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ebc6:4e0d:5d6b:95d8%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 09:45:46 +0000
From: Rasmus Villemoes <ravi@prevas.dk>
To: Adn Elkawass <elkawassadn@gmail.com>
Cc: Marcel Ziswiler <marcel@ziswiler.com>,  u-boot@lists.u-boot-project.org,
 Tom Rini <trini@konsulko.com>,  Simon Glass <sjg@chromium.org>
Subject: Re: [REGRESSION] Re: [PATCH v2 5/9] lib/string.c: implement
 strdup() and strndup() in terms of memdup_nul()
In-Reply-To: <CAMdMtqTYmAfziKmYKGbO76RsMYAPfAAobnHPeL0hC--pHngQQg@mail.gmail.com>
Organization: Prevas
References: <20260421075439.16696-1-ravi@prevas.dk>
 <20260421075439.16696-6-ravi@prevas.dk>
 <AcudIuPdPJ5-kqSj6e-s_SQbe9Z8Q5HcjiZsubil4biPj9gti7a9LBnOeY9773esCblkiUJI8hX-N9MbZi_fjg==@protonmail.internalid>
 <eb6c3466ddd897979fc08742e721d911fafef190.camel@ziswiler.com>
 <dkoQtduO2VZZSg_twn6aEON3-1NIERFMb5inRq_5NFYBZoJupMdXDBX_2xw5aceIk258QYzLZqn1b6Fyfrr5KQ==@protonmail.internalid>
 <87wlrm2fcg.fsf@rasmusvillemoes.dk>
 <87h5iq2b5a.fsf@rasmusvillemoes.dk>
 <3LJVTgui0zyiZVaS8LXbBjfYdBiNyhkZtbw-OL2UG6IhaHZ7X136oWy2d1pyHVMeW3rwROI2mlWh_mRc6SIPUQ==@protonmail.internalid>
 <5eae035c16410c2ab0808e3897fb56ea47b23aee.camel@ziswiler.com>
 <87ld7y13b3.fsf@rasmusvillemoes.dk>
 <57906fc107a048d07bd1ecc9362ad47b3590fc33.camel@ziswiler.com>
 <CAMdMtqTYmAfziKmYKGbO76RsMYAPfAAobnHPeL0hC--pHngQQg@mail.gmail.com>
Date: Wed, 16 Dec 2026 10:45:45 +0100
Message-ID: <8733rxd0dy.fsf@prevas.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
Content-Type: text/plain
X-ClientProxiedBy: GVYP280CA0045.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:150:f9::14) To AS5PR10MB8243.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:681::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS5PR10MB8243:EE_|AM0PR10MB3234:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6cf28e79-fef4-422e-a859-2ba8f9f6cf40
request-id: 8a1ae1bc-1c29-425b-cc51-08df5b595c00
X-MS-Office365-Filtering-Correlation-Id: 8a1ae1bc-1c29-425b-cc51-08df5b595c00
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|11063799006|5023799004|56012099006|4143699003|261009223027099003|8076099006|17096099006|6133799003|18096099006|3023799007|18002099003|22082099003|261028144727099003|261022075727099003|261021121427099003|261102123227099003|261026121527099003|261022105027099003|261026140227099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: eXyDO1r0Yk21385gJxJVgUZxw3V/X4XGBW32seuuPyea4fyDwbAW2o5fL30E/a7r0wu3hBnpGaMCJ453v3/hW1ehroyUiLOTTkK4tIxNuyFk4v4DoD+gDuwCXbluqkcaQuetdky4OA6BLq2fyG2+AwYHNBYUqyikK2SMFrYBP/UodWTTpqcR/5U3AAuBienXoZDiRboTxWbYq7nh+SkvqR0v+0JWifYRhRqxrfXjqDhM5naEl4lPJGNCBALPCcU2ctCT7ka8zP9dwTJPHDRt3ze++i/t1Qald9RKXM4BKFsWaHa8AJupGwyqumPga58deeIO5HSeI6AbGo57ot//FmZimwAC6fwUeW2Dt7LX7F+FEqBtbTrN52Te8thMHYxYD649ZANodhdwJ2RIHXa0q46zDEyzIXQQIIBEVmasCQeuLRAk7nvclOQv7y3NolkkxjD0mPWi/1crOsu0i/GAH6v3JFE5QMou2nbeFIwQlBwqGq+Fgt34PCJJkg0DeGVeu4czM7p6BRLvINyR1+NeZwcH1jClm8SemJSSKFKa1lq6ywfQVIdtpLHdCD6wzTTFr6EKZufqblsUSnusB/6Werag6f+F6QY3mnBh7GcizkyS6BXWjBVGVNij0xT6waReMC18jaCClalghBoW2IEWxTQcvVzpsIKgqX50/n/bCHY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(5023799004)(56012099006)(4143699003)(261009223027099003)(8076099006)(17096099006)(6133799003)(18096099006)(3023799007)(18002099003)(22082099003)(261028144727099003)(261022075727099003)(261021121427099003)(261102123227099003)(261026121527099003)(261022105027099003)(261026140227099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?b96n9RYMyY5Hi8apOW99atQLGanCFqZPUtZ/z10S8NU9iFtU7a24tv9FVmao?=
 =?us-ascii?Q?j8hflIBB9jPYQrJI98QVXGjAHm5vazwtygyMItIWQ1LvgxSZq6d7yH9+Z/cc?=
 =?us-ascii?Q?UGU4kHjCDbLnmDa0wWRm9zYaHivqLZvJwhmOFZEyvTf0x8QSHy4Uts8VlafN?=
 =?us-ascii?Q?6V+bDCh00aDfTDVBOGZdUji2LsdKkHhj4qhqotyLv3zG/o1UGo3nt1RImF+y?=
 =?us-ascii?Q?684UFmiMbNypLb2KExIrGNw2bdbXIxnthgfAoz4E+w7oLr5BYZij1RZ53WFp?=
 =?us-ascii?Q?1O/vKWKm8hwJXcNJ57ghPcBCqvnPTH7QYltD31nfPNObOAIRoKkQXk0IUz+O?=
 =?us-ascii?Q?NPgD9Gffhk7hHIrUWcLeI3HhUmqVYUY4iHjQM2OKS0qbmPjpnrS1TInY10Wu?=
 =?us-ascii?Q?NZnOka5MoJ8nCrU7AsKVHlM6ubTA/F6yhiyRYHDO8yRweEZnYjCo38yvT7gE?=
 =?us-ascii?Q?U95MPvmdAJksB0gC83rx1tPKosVb7rI4KU7MCSEdEW00MOl+q17q0obT4pHU?=
 =?us-ascii?Q?UfaDOjMfCD8GmWQ8CHoUCn3u7vhve2JLXfrXOYqrBIiBfTk30jNFtLOIucNJ?=
 =?us-ascii?Q?mVqAwlv3ZIbfK58VJ5lnrJG8+KsGWiavDRAgQSLs/yRtPBKtqI8jUfqzpH2R?=
 =?us-ascii?Q?jldtpeozC8oPAx9eMJvnUkxxpwtEpYdm1rTTj5IMEC79sxfPH011LOyA5wCL?=
 =?us-ascii?Q?IU5HDEmxbLCmcAm9r3HVC1VFhebsESohRInfWnB1TdyuQ70jkwhqQQYMcOXl?=
 =?us-ascii?Q?wEGKztKkxlAEAQifkcR4BV3yJTKoVeL/SI4KOScnvlQ9EU522ugwL5sIRWqO?=
 =?us-ascii?Q?1kj4fHj6zI92TkPT5Y5xC6gkrMdTZK7hTALhyc/ZtHwVGAisjAvS0L5ASJSD?=
 =?us-ascii?Q?o5glZW/0qNlm52bgSBG3Q6ExNaNoMfDPWvKMIeS6I8hgP877BmdrnUKwSk4D?=
 =?us-ascii?Q?ht0EP/WUWfYPCR5Fo4HeSxYRWffDC6+wjlVp5k8+AYwsni86g9K8MZvNfOIv?=
 =?us-ascii?Q?1uiVd+6ac6AWltWMTX/4khJAabZZUBj+umblPXPO+o2YmPCH94J4XWUKwuF6?=
 =?us-ascii?Q?QHF9yUIxA2drYq7SSdChkqx9HqdawWLjiE2FIexQ2ufM+dYlTFgSUOI6u4H3?=
 =?us-ascii?Q?MUu5es8SdqaawBF3oQifCEsw+j6FV8VkU6dZon9NSJ+DeZKhUZvGI0MatfE1?=
 =?us-ascii?Q?98hDENwHHZhASOXS2I2F27W4+c8LxAKd1yN2tAI3K4smw5hpXg1UQGl6iIWp?=
 =?us-ascii?Q?Hj/EQM1WkwIKUpud60tfOHy6s53vX9xmx72b3bBSTBA4AyFl2J41W6sRTqae?=
 =?us-ascii?Q?7r9vgW9KVrUFPSLki/HOM+dgc8oMR0y5Qe9JqEjbYQbQxzbdCxTCrP+NUw0Z?=
 =?us-ascii?Q?CVcLVXSqBbG/PrfCaLgPljP4pzUUZMz0k+ZL+11lGlLKTP98R5nZ1Zasm4E/?=
 =?us-ascii?Q?NW8UmSXcJ+6tM/UedNHN6lV56LDy8Qh5oHAgKk4BG0+zmJgcBbw2eKGXejrx?=
 =?us-ascii?Q?pjr994dRWIBc1NTdB5mD1PsIC4yvPPRaXRiigPdKEizRXr1pHIXavXKGOuGX?=
 =?us-ascii?Q?nJYf/zorK3rp6nKg18S5GUPH7KGq/Qd1ef4iwlTVc9E1X3n/0dT1DOw8/cjG?=
 =?us-ascii?Q?UJhTGBRMdzuY74g4pe/gbwHotblvZH8aSwxGdorMBcS7Ch8JTAyNk3qmegXq?=
 =?us-ascii?Q?lZVAHM3tnASnBkGkm5x4IX9vw6i5h50PmUBNcLoZYxLRD15sllHkyIp8TgLN?=
 =?us-ascii?Q?TthNcuBDidnQbcqPcFPxQyqlqQ+Z97g=3D?=
X-OriginatorOrg: prevas.dk
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a1ae1bc-1c29-425b-cc51-08df5b595c00
X-MS-Exchange-CrossTenant-AuthSource: AS5PR10MB8243.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:45:46.5721 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d350cf71-778d-4780-88f5-071a4cb1ed61
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nURnwUA5n3OJSz5MnQbZWj0ZjR9JS3QvqGE0RJisD+OwBYer1r5EB/9CKXAnWAtek/aAQ7HfJa7EXaXSK6HydxFwrr4DGxTgf6kRT2MJ6aY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR10MB3234
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12 2026, Adn Elkawass <elkawassadn@gmail.com> wrote:

> Hi Marcel, Rasmus,
>
> I managed to get access to my BeagleV-Ahead again, so I spent some time investigating the issue.
>
> I was able to reproduce a similar failure using GCC 15.2.0 (Ubuntu 15.2.0-16ubuntu1) and GNU Binutils 2.46, where SPL hangs after printing "Trying to boot from RAM". Reverting ee8be5d4a103 restored boot on my side as well.
> While bisecting my AON series, the first failing commit was 6a662e30f218 ("riscv: cpu: th1520: Deassert module reset for AON subsystem"). However, replacing the actual register write with a NOP in the failing binary did not restore boot.
> After several binary-level tests, I noticed that the issue seems to be sensitive to the SPL binary layout and even small instruction changes.
>
> disabling instruction cache prefetching by removing CSR_MHINT_ICACHE_PREF from the MHINT configuration in
>  arch/riscv/cpu/th1520/spl.c also restores boot without reverting the string changes.
> To make sure this wasn't due to a change in the binary layout, I modified the original failing binary directly, changing the value written to MHINT from 0x66e30c to 0x66e20c (clearing bit 8). I verified using cmp that the two binaries differ by only one bit.
>
> i got
> Original binary: hangs in SPL.
> Instruction prefetching disabled: boots reproducibly.
> Instruction cache disabled throughout SPL: boots.
> Data cache disabled throughout SPL: hangs.
> Branch prediction and return-address stack disabled: hangs.
>
>
> I rebuilt and tested the complete AON series with only CSR_MHINT_ICACHE_PREF removed, and it booted successfully without reverting the string changes.
> I am still not sure about the cause, but I thought these findings might be useful.
>
> Marcel, could you try disabling CSR_MHINT_ICACHE_PREF on your Lichee Pi 4A and see if you get the same results?
>

Hi Adn, Marcel

Thanks for the detailed investigation.

Since the problem seems to disappear with a change in toolchain, or
turning of instruction prefetch, and no-one else has reported a problem
with these widely used str[n]dup functions, I think it's safe to
conclude that ee8be5d4a103 is not a fault. That just happened to expose
some change in code layout (or introduced a tail call which perhaps
never existed before) which triggers a cpu quirk.

I probably can't help any further, but do keep me cc'ed.

Thanks,
Rasmus
