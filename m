Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A06B606A31F
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 05:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=UN/+YQFk;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=chzgTdUS
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E4D956082C;
	Tue, 15 Dec 2026 05:38:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kV1EvTuwE9pD; Tue, 15 Dec 2026 05:38:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 409E360649
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797313126;
	b=Ne/NV0+OR98Aw8++Ew/WtTh+M1KhFydLmqSuXUPgb/tx16NnsnJW+/IYYXUKwGOS8MGL
	 smlbXBEO5L891cTwP+ffHn+DSHBCGOGUb7NGQwQFtT2/SKuHc7n5Pt011LkTTY+D9g39N
	 HeVg+NsEiWVjkJIbZ8VlXuOzLFxrgb7f8XX5v8C9CP1ACkCQlFstmn51NpQe4uoXhR8yy
	 uQSpubMLPFZGRe7psStwhSlPQYnKzh2uFs9YcPtNJv5dtDtymuQOVkXKuB+N3uw+XnMoC
	 c/tayJSfSc9ZcWZbvAf8tVzGjqAuop9DC1Zr7dO8+Y3bA2JUDSiFOwde61l9UwU5m1g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797313126;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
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
	bh=C55nF5n2JsBGc+O3Wx2G1swCMaABXTZ6QLnhA4JRF9o=;
	b=e7JOh7jNixsFeZi1sPOmgFSc2k9MqJUoAjHVyhEYCcfE++y3haSs+sJ68VcLnoHWiDqs
	 JJzGm6T4TBl2VlFQw69QwvWLLQYlKpy6wUocYoDEW1XRMDavBJI2Q0+ovTSRIscTQROOW
	 m3iYInVaSK40x80Wt1bAOv/cebEHi18wNR+K2EnvNB3gYIMHaE2thHL/wlCgoh5+n4LVp
	 qSOz1/ef71AWTywYcu4uJNEm+UcUNbkUrmf2p6D94luG4demj1o/1SofLgM4xVbnFE85W
	 dL/K34J+KcpaZGyv/75ir2J7T9gh9Xc4RSHx2MC7ROf4f9U9BTHBM6A3U2luxoDTUtg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797313126;
	bh=C55nF5n2JsBGc+O3Wx2G1swCMaABXTZ6QLnhA4JRF9o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UN/+YQFkwByRibr/xL98GQiyVcHkX+8pAKp/7sCP3co35qWvMZacZYUCcY2Oc+E42
	 aqcXeKgD+DVTN7y8fL3Pi/UN5n+lwFwUnXagmNiCdPWIQYIoPXJwHbqVr0V4AdXEbB
	 IDqLLNWFhf9W4di66oQQILlZewg7V2/l560kEf3VvdmX6+kh5AtSNnOb/LvBexVhSL
	 OMt3pCZEIJrEcmFvICQKbDtwhOrxmdn1b/BrgxFflBpKJuZ7l7SKpYs6xzew+6Z4NH
	 u+dNH7er22SoThYJJHWYSYd4/h76nCJljyklEa3xrRYZiF2uWSVxBT5qJ7WMc0cXfq
	 FpUeSSKcdxfSQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 409E360649;
	Tue, 15 Dec 2026 05:38:46 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1221E1BF
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 05:38:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 03A08404C9
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 05:38:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L1Yos9jsff1e for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 05:38:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 17A53404C1
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c10d::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c10d::3;
 helo=sn4pr0501cu005.outbound.protection.outlook.com;
 envelope-from=alif.zakuan.yuslaimi@altera.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256
 header.s=selector2 header.b=chzgTdUS
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c10d::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 17A53404C1
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 05:38:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C55nF5n2JsBGc+O3Wx2G1swCMaABXTZ6QLnhA4JRF9o=;
 b=chzgTdUSo50BqYohCXYv+YCZbH2As3xsy9r00n9hyyDGaJShc/vAPCsku39atKItspiy9CI/vTUHsN/7nY6Axh5TmxpgXu7agrLokCEmW6Sv5Qv1xeTZ+RLl/EhczWgMW9hd8sqlDGJc7sRDfSEZOnTJ+o4NkxyWkq1iNtE6OjgrmLkR2DRZ5RhjJpJOl2THxw+9cjsZRy5gioQHQaytX63qnZhZKP68m/vYO5ADJYk4DNZwaIQiGij/7Cq0qSCvhgbmzlrhsLxz2qIY5AMan6ms6LjA3hlEDuAFLuBhXa8PdopYGwabdTSSe0q5cYKW7X5DaWYsnSpGrDsF+wqLWA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from PH7PR03MB7063.namprd03.prod.outlook.com (2603:10b6:510:2a4::6)
 by SAWPR03MB989596.namprd03.prod.outlook.com (2603:10b6:806:55b::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 05:38:39 +0000
Received: from PH7PR03MB7063.namprd03.prod.outlook.com
 ([fe80::f6cf:4203:1cbc:cd21]) by PH7PR03MB7063.namprd03.prod.outlook.com
 ([fe80::f6cf:4203:1cbc:cd21%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 05:38:39 +0000
From: alif.zakuan.yuslaimi@altera.com
To: U-Boot Mailing List <u-boot@lists.u-boot-project.org>
Cc: Dinh Nguyen <dinguyen@kernel.org>,
 Marek Vasut <marek.vasut+socfpga@mailbox.org>,
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>, Tom Rini <trini@konsulko.com>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
Subject: [PATCH v2 2/2] MAINTAINERS: stratix10-socdk: drop departed maintainer
Date: Tue, 15 Dec 2026 13:38:24 +0800
Message-Id: <20261215053824.1814645-3-alif.zakuan.yuslaimi@altera.com>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261215053824.1814645-1-alif.zakuan.yuslaimi@altera.com>
References: <20261215053824.1814645-1-alif.zakuan.yuslaimi@altera.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0210.namprd03.prod.outlook.com
 (2603:10b6:a03:2ef::35) To PH7PR03MB7063.namprd03.prod.outlook.com
 (2603:10b6:510:2a4::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR03MB7063:EE_|SAWPR03MB989596:EE_
X-MS-Office365-Filtering-Correlation-Id: 7a144762-6d29-4d59-f75e-08df5a6dabcd
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|18002099003|22082099003|55112099003|10067099003|261009223027099003|261028144727099003|261021123027099003|261022105027099003|261026140227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: x10kcaJBAb9MZlvrbqyrtp54JjLgvRqQ0MoazX2wK7ynXS5UJ4YTh8ARM979liSRhyqWkQuOWfErJGbw1Kga0HXE7muSlLlYnEMsRxIavp1lKNOi/2KYeW/j20WPRkjR/lkKe9CGnmKqysOgSW8kDAjbzjVcoTbu3ponOp2Lyi9RD4z2dREp6vxuyBZVkZHG2GVirrkYR/65XPpO3Lun6hjEAlsgu/s3N0mq/kW3cJb1HdLVSRMAsjS2+KiZLiqH87qisfacGPW0735Njwb5jAsENCKmTzEUMysKpujHdBD878DLW2Ovimtk9KMuijVYRC9TJwX1o+jdFUl+aoK0nr33RTBsMD3xnhyHoIydlVmcdCQUJLkTtyTiIdlqxjqrrKhfLzuefKVaIzoqzZvQcwfE7SbolPdgaKvdbxcz99WWei+1pgIosKMPQzgSKBV9cBwy1410gtwrHItY49nizCW7lxdK95LA0VhekKI9eY/5ov8Nml5sJoZYo1tSbnEk+tenw5RBKP5wxzmS6W7CjQRbmRObk6/zy7oSvcgpEKlxqW1CYcE4txHgPk/QoY/x1wm+akmWUrnaoGzNMQGd76ODeSYr64NlM6roeB6lkOx8jKCVWyYO/37vf2EDKGw0z1HQRTNXWDhjT7RS7QpBWgAzlKcgya9XepcDnx8ditc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR03MB7063.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(18002099003)(22082099003)(55112099003)(10067099003)(261009223027099003)(261028144727099003)(261021123027099003)(261022105027099003)(261026140227099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?NxvpgRug0WgHLH46m0j7SYyAmUUNWibCBPDZZ9ip1zdQD8YfKoWYO5G2o3hG?=
 =?us-ascii?Q?5jxkcW59lwdn1Q+BxdorjqzKgQO03RxlSMN06r3kBRfjgUfYnd5af3w9PdfW?=
 =?us-ascii?Q?7rVx5BK6A7FLdKywtj7yOgKc+rvoQgs+cle9culs2cBbknW2y2519K+eqpaN?=
 =?us-ascii?Q?fU8RZsk2owz7i4x+rt94IDXg5eFKMPn0c+rTKYi6yVk7NawEoUIulSUpU+FM?=
 =?us-ascii?Q?eFJodypGlvJ1MDoxNgVN10v3xytxiMXl3V6yG8QxFiTqF+I8DQc9kTAEyT1F?=
 =?us-ascii?Q?ke7d+RQKTEYaClIUoEieH13lq2Til6TmR9UQzPJYxqzZXJlvE8x+TA4NoTU4?=
 =?us-ascii?Q?wlnIxRYt6BAoQLsFlX5COiyznDe3kyD2qmCQVKEYNRru3v2f6Y++yzhj1FN7?=
 =?us-ascii?Q?jIbXRqsqPowr087NzZOt/qxayCbIhqZy4O1g0U8fQGM+6ROrMUdCs81Enwtf?=
 =?us-ascii?Q?LkPoBkQQF/ApwvRcBY3gxFspo+W3ia31X9/bF2T4VRad4hn/OAVQV4zvLHcP?=
 =?us-ascii?Q?BiI7fbSUksDYYszr051PHZ55aqLzX9nsBhNMjHgCHQg7j7Ax+9IFfE+FsM3m?=
 =?us-ascii?Q?ayaVy12wkxL9zYYj8ytL4NDw+pYWncYvlmD4oKwzGaLwbzJJSSXDMyATPfal?=
 =?us-ascii?Q?9Kb93/LsLH981PvqUHY37xv2FpsUevTg6HH1LtO3asFIWOw8Nrnd1mrTDqqY?=
 =?us-ascii?Q?O6oUhlBgXVkjRiEopqFxUNY8nQGyXpqcUj4u5jqZ0jyfNNgrmHF+UAu70Ysi?=
 =?us-ascii?Q?6ZQhX/34sEPC5yToBXYz/kLhXM+ihCMuPLGc4VhO9uFpoVari4OjGPyeOm+/?=
 =?us-ascii?Q?jTkMWCy18sQzcU2AJMB9J2jSo3yNNuWXThZKfmMoyJuei7MidArZq0NClFFo?=
 =?us-ascii?Q?IrG2pbirJ2I1AqTkSBlVxKMWVmS0yuCUOtOaGgxpckdH8+9G7PcZSSeb9k2G?=
 =?us-ascii?Q?zMFa3VsW1fxuXg8D7Fbc+t7is7WuB6J5PrdmQQE+2mffVwzpVMrPg1On13jb?=
 =?us-ascii?Q?zYQWC+6g1ALZgobe5Hk8ZWthEWr7sJ1hUIQnQzlPvGOrcH1xcXXK3eEPft1F?=
 =?us-ascii?Q?tEgj95r/4fHsbX5Xs2XnM5SSI8P0j0WJbvtU/gd+NWcyMQbojmUThbc77Efn?=
 =?us-ascii?Q?O4zzhY4LJCuoSoOm5Mgie3MKRB0s9EDwVH+hsr9gCquXIc+nXHUTPOIljCRV?=
 =?us-ascii?Q?L4rvSFqgiQUJ4nWpKKNmxUfSd/VRoVlrF5HvN+DrYWz2cdIicZosfcC2pjz0?=
 =?us-ascii?Q?XDdp8VI9c8UpT/fPQmRVJN9XL/4UEkudbPlhIbc7HZqWRFxjo5yExDU9FKyK?=
 =?us-ascii?Q?FsKvP1u8VdDxnNG/yTzo0j4Jkwzu9aadbWJHjc57lGM7I4w5jbrv6W4O2ibD?=
 =?us-ascii?Q?/zLscE3xUuKMkSdmd/YcXF72k7Lpj8gSM3vPGKIleo5YEgUAtns2gWOMWNk9?=
 =?us-ascii?Q?RAAGDDwPkVqKYcJSPsGjVLVzas6yN5YwWbCYwNyVp25Pi1rEgX02Sxl+2uv3?=
 =?us-ascii?Q?nmGxTaH2dATBznk7ILYsANJbapVPZRYvk4sjTMd9/ZLdQuLxJmVu50FS7UkN?=
 =?us-ascii?Q?2OJ3VBllDrfFyDcrtQRBf/cvVvNCbR8kbcrSpsOh0RfFmOVa/BJ99oCw1ugW?=
 =?us-ascii?Q?K5byVf2ePleVHWjOq7yP171yfr0L3CZNY9zwf8lSNB2yBvrImbaraBoI5Uex?=
 =?us-ascii?Q?fGAOnk8+Cj8kR1UYU2WFCXl6sDjuhNz/BMdJJEF/mSQBeRLjt14Z0nr1reJB?=
 =?us-ascii?Q?uXHa+W7IJACmrH5Hjx7XRHtk6PGDtcI=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a144762-6d29-4d59-f75e-08df5a6dabcd
X-MS-Exchange-CrossTenant-AuthSource: PH7PR03MB7063.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 05:38:39.3548 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 40oL2ILqrbKsby+VJQWH/IlzY5QOvXdJYHWwobX9lpaUesVGxUEy2yIRHmTCvy8/usQtpbVz20xCS5m7wbfv7pY0mrCTREMI1EqFUUI2678=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAWPR03MB989596
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>

Chin-Liang See has left the company and this email address is
no longer valid.

Signed-off-by: Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
---

(no changes since v1)
---
 board/altera/stratix10-socdk/MAINTAINERS | 1 -
 1 file changed, 1 deletion(-)

diff --git a/board/altera/stratix10-socdk/MAINTAINERS b/board/altera/stratix10-socdk/MAINTAINERS
index bcfdde12978..52de7f4babf 100644
--- a/board/altera/stratix10-socdk/MAINTAINERS
+++ b/board/altera/stratix10-socdk/MAINTAINERS
@@ -1,6 +1,5 @@
 SOCFPGA BOARD
 M:	Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
-M:	Chin-Liang See <chin.liang.see@intel.com>
 M:	Dinh Nguyen <dinguyen@kernel.org>
 S:	Maintained
 F:	board/altera/stratix10-socdk/
-- 
2.47.3

