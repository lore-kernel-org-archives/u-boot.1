Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F21CA606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 02:41:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BzAkIvpb;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=VWfIx6q/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B3A4460622;
	Mon, 21 Dec 2026 02:41:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HNdaicS4c2Nu; Mon, 21 Dec 2026 02:41:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D91D360628
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797820894;
	b=P7yfNY7rLHMNErU6n6CJtl077meWWL43pveeIrTXA56UgEawfh8qUZbC39fD7KIAEVqA
	 2FW9I7USQ26YjUnbACnXBiFpQE0WqkVO9U0alTS/ZhyZxJasUq09L+41qLyVp5kyg8ZW6
	 Oulsi9vwnY6E4QF3YKqM+E67AJ0cEDdxQ7Gh+01Q4i/T1NS1S6X/S6n93zV025ZiC4CAJ
	 M/vrPNuX+VXKkD898eYLFOf/PLj+HbLJrbS0DzZ/uyWdHSYkWN4nDgzTv4IY9M3zoZrGR
	 MLa9TOMDxrZXSKcU/zZDacaFYN6VQGsw8Jh+VPdW7rmcB7mREorpvZpRpcr5VoMEIzg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797820894;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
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
	bh=Prq/4H9UHm4YARGWUKgnm6CRmneK+J7fmMGODN2ah4c=;
	b=YAf9hZMJRn16R4poQkVX61woTC296DH6T2qccxhAFJ8Y33QJjMefU3zUoOSLicWw1XnG
	 PsqqkWw904DmBt4RxQdQwtIZz1ShPQDKUimsvdkxSEttiS++UDTk9JR9YI0UjIChrckjF
	 T6PMsdmZsCTLM55irYasjzuAtbValoKJZLbSU/tdjfOGFf9na3vt7dwiutlkLpasn0hZQ
	 mtwquS4O3SjaQxeGLjdyrYB8JlLZ9W7wd3Z5DIg58IK1neeWVRi9/CGlk8FardBj0wgxP
	 ruPZlb6k9r8kaS7fsE2VzGGED5UBn3SEqz5x+XnUtcWj+PY4B5wFYvOw/tmN7SA/8GA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797820894;
	bh=Prq/4H9UHm4YARGWUKgnm6CRmneK+J7fmMGODN2ah4c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BzAkIvpb+Hel/cL+KghsxrW5AsmL5m2GPP9punBDMPB9NI1re65+6X5/yYehfWGkv
	 ev8Ag4YD+7J2ScwY2YYhPyTzvxDuFbRDERT/6AOfBiDm5wwTQ9VNsYZ+jpW8cMWFsl
	 /qUkDfKQXr2MqysSZ/4I9Ks1zMv0AafsVICLwpJ/HYHDz+m0VQrvY31kD7At83p8+3
	 SzW18/xiqqfHgP7uAB576gmzjv7EJyTw70AbrG0nYRYUr8mOKWLcD8S8w/U2QoTRoz
	 6s0505og//0JgCmvWHpEyuUSMtsUnAHY25sfzIsTZiYmfPdBb+VTtob+8/2zHjXSOw
	 zZ7P3NViC1wAA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D91D360628;
	Mon, 21 Dec 2026 02:41:33 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 08C439DF
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:41:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EC16180D45
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:41:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9-qAtQEHRTaR for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 02:41:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7E55180D02
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::3;
 helo=du2pr03cu002.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=VWfIx6q/
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7E55180D02
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:41:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Prq/4H9UHm4YARGWUKgnm6CRmneK+J7fmMGODN2ah4c=;
 b=VWfIx6q/d6v7oUvvefL3RpLv/Q984d8Ebgu2d3UMzGMi6oPR9XfAkfDdG1/jwgs5Kh/uw5o07+hhPDWzDzHd+GmHVroNRHo0ddeDy5odk0pxpFgr1rTs9tzo3dr8zJmr6RtYxsD4/Ps2UMZp0q8pbae7b+fr8DKdti1BOn1iwx3morQQxEdReoNmEmSvzhwgjg9OnDAnkOc4tgx7VQCn8brbLhKqsnZ3ehF18ozc8KJiz9xmk1Xqwds7q9SCmIAQZUJ8sxGImeLyfoIruaaG65TJy05lP/fwldCrpVupntKanMcEZb3Ef+8KS2zBQr6ZiOUbN8KgAQnqX+IjJwujxw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by AS2PR08MB10177.eurprd08.prod.outlook.com with HTTP via P2P;
 Mon, 21 Dec 2026 02:41:25 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.015; Mon, 21 Dec 2026
 02:41:25 +0000
From: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
To: Tom Rini <trini@konsulko.com>, Stefan Roese <stefan.roese@mailbox.org>,
 James Hilliard <james.hilliard1@gmail.com>,
 Johan Jonker <jbx6244@gmail.com>, Rasmus Villemoes <rv@rasmusvillemoes.dk>,
 Patrice Chotard <patrice.chotard@foss.st.com>,
 u-boot@lists.u-boot-project.org, Harald Leschner <picohari@googlemail.com>
Cc: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Subject: [PATCH 3/7] lwip: apps: fs: allow override filesystem root
Date: Mon, 21 Dec 2026 05:40:49 +0300
Message-ID: <20261221024114.1233525-4-mikhail.kshevetskiy@iopsys.eu>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221024114.1233525-1-mikhail.kshevetskiy@iopsys.eu>
References: <20261221024114.1233525-1-mikhail.kshevetskiy@iopsys.eu>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AM8P251CA0024.EURP251.PROD.OUTLOOK.COM
 (2603:10a6:20b:21b::29) To DU2PR08MB10037.eurprd08.prod.outlook.com
 (2603:10a6:10:49a::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|AS2PR08MB10177:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2138119d-b070-44bb-8ccb-e074273eca4a
request-id: 66e43fe1-5436-494c-8072-08df5f0be817
X-MS-Office365-Filtering-Correlation-Id: 66e43fe1-5436-494c-8072-08df5f0be817
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|52116014|23010399003|376014|366016|1800799024|56012099006|11063799006|261009223027099003|18002099003|22082099003|261028144727099003|261022105027099003|261102123227099003|261021123027099003|261026140227099003|261021121427099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: ZXCI58cwRT10kAWa4+xVToFP70ZSGA9FMDj7eEbyUWJoyjlltqsUQyJchJ2ssX09PS4LgQdMa5kjSOYm7eoAANKfd7orYJNOb46oGqkkwWGVkhFIIMObT8ydOm19+qei0SlRNJfE212kyz58Iutmap4x8GfZxQBzZY+Dk9s8C1hB9pHSxu4e5wLFMpLEbUUa6JgpbRxA9Q+k8VLYqlZG2EcB3eeVHgWO35yskClSJa25mQMuPamJb++DgQuTQy71V5jnFhAHZVzdDDX7Hw4DIMsGNuxbCVepswqth1jlXrtzuU3uMTEzzs1rBwDXokZwoAXDXCS55DzoCxJ7ufCkfJURUX87dtE8oLFv+ON2rcAuSu1THrbqlOPA+nsJ8Vskic+OrWwYvIba1dhX+0si7MVozAgDVoRYP6TOCytaVmIbPIqOYCLrhShF69L5l+Mi3eOMDsU2yQNz0kjY9kmIr3gNK4QgIakWR9yeXDXGg60YaMf4eid1t8J2exQkYkXGbz85+XDOMRalLAGWTUViTAICzoCebfj926tuNadmuszOKF4D4B/1akrJRqjzNDgQcVjCGqO/OP0aOFvkI3qB7X1PjW6AXRGba54MTC/rovl+s58/fPt5FNpD5ksXd9S5GYMEtGAKVH9I0IBu2KTVc7oSr5hFzTY1lHY+TcQKadJDPKRZlBplP8JY409YXixBNjG7LTSJptYQIy+1y64Rsh2fVBQFcBrxxxRfWcCu9c0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(52116014)(23010399003)(376014)(366016)(1800799024)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(261028144727099003)(261022105027099003)(261102123227099003)(261021123027099003)(261026140227099003)(261021121427099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?9mVWLEoD0EgO2yH5tuauA5xgc9SeQkFOFm5HXAMsS8hBzYhkB1O3NVfZYMvA?=
 =?us-ascii?Q?2GuN/Q4xKa4ucQwCBiDcY5g302bEYz3Fjx9d01ImNtxMl7woqyQ0rhSXah4T?=
 =?us-ascii?Q?NdbWQma/qn93tYRmIoPKsSMFYdpQUdb31i9ebOM0m/hMmC0cezePMgujOcKa?=
 =?us-ascii?Q?peDg1UMrEuRtQwBplRX7KZwU6wyk8Z1OunUZ3O5FV2YH7lYnAKozOAfaVTSr?=
 =?us-ascii?Q?NU5UfVVgoXHIfXMKBXjomlRYiCnYtRF3PwC+HpUsmz6zZMRwNks3OwKR7x9r?=
 =?us-ascii?Q?Dy3pkRkqkkooKA5zl/vSnoM9xIrlw0XV4hJaIbfwwNmn3Mzs8iG/k+g6SPJZ?=
 =?us-ascii?Q?MI8Q+Alz3OJLK532IpJKx5JOLZwohfvGgH8kR3mFJi7VmeryzamgaSiqHsdG?=
 =?us-ascii?Q?QYQ1a/L/vg3RTekTMDhkJ4D2yq0IRzwi3pBp5306KoDs0hcNOH2Auh1FZ31e?=
 =?us-ascii?Q?zCWyI+BmR9dPirXzAamWCfHER6Q2Wg9YP+QsHM8z1gxrxgiwmKXGnxRF7KkF?=
 =?us-ascii?Q?Rn1FcCwxmbFmAGXMA8se9gZ7hbES6yi3H4LAs/ludADmPcjE3r+jTZTLN4iH?=
 =?us-ascii?Q?eDFZCEw2mclsBYZ6lr/bTrbPKC/RDLSU1n9k8gDcozWMImC6pjvlQ2Bh8v8g?=
 =?us-ascii?Q?4oXxqk7rm8Mnqk0PEJVdrBQdm81F2FVuq9gG90WHaMpbsO9CwpkIXnK/g67U?=
 =?us-ascii?Q?WCKxQ4HhSiBryPeib/CKaB6X8kWE60+FlBhxLropgGv073tlP/9afUToH35y?=
 =?us-ascii?Q?Hi0vX1AMUmg7KowSvdv50ao5bAzV+ouyHNj0XnwNYNhwe3E8XNrTn3o7znrs?=
 =?us-ascii?Q?XRNjDOzaHXjBbP2w5kNVI99AjCkf/62gLpC6K5PQRCE0GN9PDyYzhUCHdzYC?=
 =?us-ascii?Q?9DLT/iNPGMry26kv1LS9wCDN/9Inm7D6B+duv9O5lErzWMIP2RvoK8OUEIH1?=
 =?us-ascii?Q?0m5ON0ZxO6+IdrMW9nhQ7cQxNCeHZq5Dt5n97p6cUNrWiXKSuTrYIJyhglin?=
 =?us-ascii?Q?iJR05RGoHW+Ym+OyWQiVMtSQCTWe3krq5VStQRqLL8PZ0hw7ltclBrVS3F5p?=
 =?us-ascii?Q?3boC6H/elXv5Lq/AiBbcAxYXadCP7R5gOSAnzXoHu1f1PeSBjNO9WOmD77DE?=
 =?us-ascii?Q?C2BQCFUn+hi7zIJ7SuFNTo+HynbioRuoLkdYWimKi8PUIKiIUuadGqXNRAY6?=
 =?us-ascii?Q?4LmEyEN8ApCP31Lox3gnTo1Y28m/DO9NuhXEzm89DM7qlyIQqCoe08IpDTYX?=
 =?us-ascii?Q?vZVVklhO/9nv/uhf3pkPURmNknAq6Akvy7xGcI45gZ05K2TA6Lc1CWnMUfHP?=
 =?us-ascii?Q?DhpHX8oyyXI1OWNQF9TDsRJIHwSdDDRLzXicVNajQGEvxGR2gi4sHgiK9OpJ?=
 =?us-ascii?Q?k23HuPVN5QqtNaIkmYgLELS7pol/sHLtgqOUcI5EHMb+rZvNzmKN6tQmIqT+?=
 =?us-ascii?Q?GIAHRNaMfK+tjhW9SZS+W9QzzHa3zjApB6EDPbCkTxwm35b4oG3Pp+Ud7op/?=
 =?us-ascii?Q?ikyGS6HbUzYL96xcKB0MlnZrouUbMKBrSBM38pjBlSyxA6VfpbiaGbf0VvDg?=
 =?us-ascii?Q?3gGrwJgSMuRwbq77J9qyZEhoFw2hOkkqjvAoI/g0o39edvr/rxg4jRcCOceM?=
 =?us-ascii?Q?1Fz+htIoZwQwyLxhH3ouDj7NexGWtKy40JqQsRkGqqUN2l9LfZiRLo+V4GnA?=
 =?us-ascii?Q?t5Q2iex9pWmKCcfNG2LhvVm2K9EVgYzwztdXEdBG5IWntQIbPB6ABYKBkWlS?=
 =?us-ascii?Q?YmBdTfYfr45VRPHncWubbvQmc4fS4W8=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: 66e43fe1-5436-494c-8072-08df5f0be817
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 02:41:25.4433 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /vlzPOhvLC8LstUtqFJCQrL/uBnHTM2YhdZQ2AZ0EtJTICZ7o8XxA98qEp2hEwsnokCbHuk30niVwWWbZTOKe57TmKdEhIcwZ+DbHWEkafM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR08MB10177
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

lwip filesystem use

  #include HTTPD_FSDATA_FILE

for reading filesystem data. It's possible overrride HTTPD_FSDATA_FILE
define, but relative path starting from ${topdir}/lib/lwip/lwip/src/apps/http/
must be used. It looks bad.

Lets define weak symbol pointing to lwip filesystem head node, thus
anybody will be able define its own head node and use its own fs.

Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
---
 lib/lwip/lwip/src/apps/http/fs.c         | 5 +----
 lib/lwip/lwip/src/apps/http/fsdata.c     | 5 +++++
 lib/lwip/lwip/src/include/lwip/apps/fs.h | 2 ++
 3 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/lib/lwip/lwip/src/apps/http/fs.c b/lib/lwip/lwip/src/apps/http/fs.c
index e36d3951d78..54f9737143a 100644
--- a/lib/lwip/lwip/src/apps/http/fs.c
+++ b/lib/lwip/lwip/src/apps/http/fs.c
@@ -35,9 +35,6 @@
 #include "lwip/apps/fs.h"
 #include <string.h>
 
-
-#include HTTPD_FSDATA_FILE
-
 /*-----------------------------------------------------------------------------------*/
 err_t
 lwip_fs_open(struct fs_file *file, const char *name)
@@ -55,7 +52,7 @@ lwip_fs_open(struct fs_file *file, const char *name)
   }
 #endif /* LWIP_HTTPD_CUSTOM_FILES */
 
-  for (f = FS_ROOT; f != NULL; f = f->next) {
+  for (f = lwip_fs_root_head(); f != NULL; f = f->next) {
     if (!strcmp(name, (const char *)f->name)) {
       file->data = (const char *)f->data;
       file->len = f->len;
diff --git a/lib/lwip/lwip/src/apps/http/fsdata.c b/lib/lwip/lwip/src/apps/http/fsdata.c
index 50bc87acfff..31f2031209e 100644
--- a/lib/lwip/lwip/src/apps/http/fsdata.c
+++ b/lib/lwip/lwip/src/apps/http/fsdata.c
@@ -334,3 +334,8 @@ FS_FILE_FLAGS_HEADER_INCLUDED | FS_FILE_FLAGS_HEADER_PERSISTENT,
 
 #define FS_ROOT file__index_html
 #define FS_NUMFILES 3
+
+const struct fsdata_file * __attribute__((weak)) lwip_fs_root_head(void)
+{
+	return FS_ROOT;
+}
diff --git a/lib/lwip/lwip/src/include/lwip/apps/fs.h b/lib/lwip/lwip/src/include/lwip/apps/fs.h
index 0aeb1641d27..b539255166e 100644
--- a/lib/lwip/lwip/src/include/lwip/apps/fs.h
+++ b/lib/lwip/lwip/src/include/lwip/apps/fs.h
@@ -136,4 +136,6 @@ int lwip_fs_read_custom(struct fs_file *file, char *buffer, int count);
 }
 #endif
 
+const struct fsdata_file *lwip_fs_root_head(void);
+
 #endif /* LWIP_HDR_APPS_FS_H */
-- 
2.53.0

