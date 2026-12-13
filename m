Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EF3E606A31D
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 06:51:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XhwbDGzz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WiG5h6Gy
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 254596065C;
	Sun, 13 Dec 2026 06:51:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IlTiLB2aNTo6; Sun, 13 Dec 2026 06:51:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8AFB760649
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797144706;
	b=E3lPXJDnFvWjH0gbPxWPoX4igCtsz13r8O3ObDMcsfyhq9/HViRX8qNUq1jY7Nx+yaya
	 XT5JiG9QBTiGDTOJvHs0yQiXLCwOkanK8rLxMaiaZmZliUvqcezMAWWMvnCOK5Zu5DIgW
	 7SNdpDdgnfUzqOkXIHOoAcOL0ZQU+seMxi5vKxlqcGfGrr5FHue2aFhYBv4lqrnThUkfR
	 1eeagh3LtVS5i1N7bz7AHKZaftPd+JYZxv+MPj893KvvawWbdwL8Mx0amfEWH6zn8Zw0S
	 l9+6Nfvl2lJAooZwyYYYsdAiDg12+zLYMlkkhvz27ZGI5rFFymxSkEF54gpqofn3y7Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797144706;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=cWwCEGNq79yZL5sWw47P7XDAJ7vKmyYSQrYavJPgwOA=;
	b=sRu+GU90smmfpMuviOON8s0n1nbBMyQuc70Q8+U1rSkDHHaPYGgAVWLSs0hUBZk2bCqq
	 0rc2BaIRUDu9gGrACgmdz4mOe2L4imSwLY0Mbim/jOempIp4d2UgjxOSyhXSBqiDYf1VF
	 IU396kGizhmsw4hLfoC4vcm7UOQ1dzP8DYY2qQ1fnczFfsykrUOmYMK83yU8TDnCWJNSa
	 eujddb3iojFxyXwu3gVESxLBqUNfbNxKwEj3VNDqW0AxKDqB8FRwqaGiYfs5UF/xElMFr
	 pDsMixISamZWLytEe2NsTOT9r7LGrFEYhQX5m0k0az6O7I9AuxB1vOaMDHp9xvO4EMA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797144706;
	bh=cWwCEGNq79yZL5sWw47P7XDAJ7vKmyYSQrYavJPgwOA=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=XhwbDGzzfw46dLCM7WHANZOT9XxoRqf+zKIsyz0qff94WD4YVtOrHfYLJVdbm7ZJl
	 ZdxyPXZ1fGYV8hKjqceGPSui0ICEY6JLsN+W/xOF+ppqJ0uUI9dlbMIWSfCDogG5JA
	 QEc88v/T5dmlY7GvPcrjae1sv4UyngmGgV/j8fk2dtqPhqX3rGC/u1gCsrZIVUs9/D
	 DwH//52V2QKq1UZg5unVgknPfq1pMj9fJd/0p6Hw1xMphKPAnUVNg0zqbdrSWzf8zg
	 Z3eIE2NY8uKTgoE9AYEst5rqRD9rF5V+IXUKU9DJaSaSSL8zkAgv9Qn2eJTclLuhk7
	 rB83juMrruH6g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8AFB760649;
	Sun, 13 Dec 2026 06:51:46 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3F4DB372
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 06:51:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3C48340097
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 06:51:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sdEu7J5J7n4N for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 06:51:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9511440070
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=WiG5h6Gy
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9511440070
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 06:51:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 26386441C8;
 Sun, 13 Dec 2026 06:51:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D4131F00936;
 Sun, 13 Dec 2026 06:51:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797144703;
 bh=cWwCEGNq79yZL5sWw47P7XDAJ7vKmyYSQrYavJPgwOA=;
 h=From:Subject:Date:To:Cc;
 b=WiG5h6GyXbnRLLs59or9opySQE88joyzHQuuIHzldQSeTLIkksUC5QFKUNQreKfsM
 a16hCaCGPsZLNv3JMIq5BFbh3YUkH7FCDZwX//tb10GK3Vqaq517GtYB//b/4gKDCC
 xgGd/3LeDEqEzODvU/lvbmcpJHP/tziZecziq4261cxIunvjEe+BceMscQ+f+X0y8t
 bFuKBByaL0pj46gAoVv4QlAPsvRaQtTo4plvt+4HmA4w49Yt9w4GpavwYcPAQqIMMs
 fFqPulOGaRSCdBXwmyDKy/EI2sRQ9P2kOwFQG5nVGCaJgXJBMzo0DIu9j4Ek1sGGGV
 Jea676kMBY8wA==
From: Yixun Lan <dlan@kernel.org>
Subject: [PATCH 0/2] mmc: spacemit: add two improvements
Date: Sun, 13 Dec 2026 06:51:24 +0000
Message-Id: <20261213-05-spacemit-sdhci-misc-fix-v1-0-2b5a5cf58389@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqDQAxA4atI1gZmIiPUq4gLm0lrCv4wUSmId
 3dql99bvANMkopBUxyQZFfTecrwZQE89NNbUGM2kKPakyd0AW3pWUZd0eLAiqMa40u/6CL5+HB
 VHShAHixJcr7nbfe3bc+P8Po7wnlekQS+un4AAAA=
X-Change-ID: 20261212-05-spacemit-sdhci-misc-fix-0d21d9036525
To: Tanmay Kathpalia <tanmay.kathpalia@altera.com>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, u-boot-spacemit@groups.io, 
 u-boot@lists.u-boot-project.org
Cc: E Shattow <e@freeshell.de>, Anand Moon <linux.amoon@gmail.com>, 
 Eric Chung <eric.chung@riscstar.com>, Peng Fan <peng.fan@nxp.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, Tom Rini <trini@konsulko.com>, 
 Dave Klotz <DaveWK225@protonmail.com>, Yixun Lan <dlan@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=564; i=dlan@kernel.org;
 h=from:subject:message-id; bh=W9OhMDT5q7y5PlEpm3EkGv7kpH7qxANr9qOmPotYTVc=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrHkBw3dynYoo45Jh0zgjfQls9rldYrBTYrBZhe
 PtKL21BtOOJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCax5AcBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+3HRRAAk8NQL5XdhMntkw97RTnVM+dwOsVKyPbFBI9M7CoBFnxUdX5BrIajD
 dMX3B7yzNvvFfEXZYEwNitxhavMdzahyF59GOUScYiU9uzr2ttXNJKZLHeG1+i2p5Hd6gWMPKIV
 XFAtFHr7tEPWBrJsIUWfGDg8rS2m4DamcKAohw01sX9SqR6oma1MWX/IUpagbXE9jVtc/9t792P
 KGq4i3D2pUFyx1BssYIvT8B8K8QBP1Fdnje1mcRCw10x+G3FCIGL/nQ74EHiXSuCeAp3RsRe4U6
 rzNRcQxEiJzsG3ab4nM+h4mkx8FJEEsfEKWO4bT1FPrtG0vxr2A+QVuAikUv2CG5IK/tEMh5E6J
 vx37X7ZtB3BvdTmfC61k0KNnpC3LCe18UjMaS3oYUYC3C4P2bYCfHnK6lan9RZ7S6i8r7/VhUk6
 +Q/V2ckQw8Q+l9YINHegUydf7/PoA6apTDcwhSs7rarr8IaV8TiLvy24hsaH4b+nQsKRjHId+zB
 bQDyc2QDEYa0BwZ0RzdQxXsJ7LxsiuDoBulZshKMt15sonO2GGWCw6UUkRa6WZStjGtYAICEr1o
 2Qe3HX3Ivzzt/Fj1S8gtSNpq8gtVwEMTXovGr13Jmje039cKz8fWmBU1Z94PcjZZfH10i9czgE4
 tzI9c/W9CFTjYuQsl/NS/Xjnfq0wb8=
X-Developer-Key: i=dlan@kernel.org; a=openpgp;
 fpr=50B03A1A5CBCD33576EF8CD7920C0DBCAABEFD55
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These two patches are quite independent, first one add support for
MMC_HS_52 and MMC_DDR_52, second one enable CMD23 support.

Signed-off-by: Yixun Lan <dlan@kernel.org>
---
Yixun Lan (2):
      mmc: spacemit: configure tx clock
      mmc: spacemit: Advertise CMD23 capability

 drivers/mmc/spacemit_sdhci.c | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)
---
base-commit: e6b2e81e44a2945881c2f7982f9fdc49c4b796e0
change-id: 20261212-05-spacemit-sdhci-misc-fix-0d21d9036525

Best regards,
--  
Yixun Lan <dlan@kernel.org>

