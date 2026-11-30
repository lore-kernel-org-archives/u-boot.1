Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88865606A325
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 15:07:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kcnld6e5;
	dkim=pass (2048-bit key, unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=bS/F0+R6
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C300E80D3E;
	Mon, 30 Nov 2026 15:07:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lV5fu9pD5PFc; Mon, 30 Nov 2026 15:07:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 20C4980CD9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796051248;
	b=A9axw0pkrIFEi9LMJqCkTcYAEkGGlFnuOBXKxRpZVVFXzNp63QwUhJAxxQLLgAUsI9h8
	 9yWYhY/0fnBnDEdSx+OiTY0JCgQmZmG7hSWtBMCXZsc6fPlU3KaneFzAcFWmTkN7WjsIp
	 ErRyPiKMZ2xgOASd0vQUGY4+crE7opgSBab4rzwotqzInLfdDLwC+C7Oc3cTlluM7KFVE
	 fqMhnUuunaaiH3gVgYC2Dx1YHvAw8zYcttZD2pqVTJAeE3L9uYwQchCVE1Rh+FZ/0ixBj
	 CdytYJoBerbZrd67vkDEY0Wf64B8Ser1xatJRIJ14KyuxfmUTQKqrjxlOarou99xtwg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796051248;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=XqcsuNcRpKVIgdXvdHBVU7mZ0swCmoA1FJ2+WVXq9Kc=;
	b=stFUvg0kEF3GykFscMwZWWrV4LhGZKuKNXGQEDuooyV7+qonKFsDDh7WxfBAUI2pYx0C
	 JiLh/dvwFqMdqbm2HzUQHyhwezpc3jgMv1IW1rgZ5yNjRC5zbDbVZLGx7SX/Y7ykEeAwk
	 nXcoWB7iG6ZeIekfmzs8njb9MElhijlR6cXKk5eegeN11Z5q8JlNGcoDG8bvzCpjRFePY
	 wuCr1j+PQ2q1IdadJ7BA0YmKSe1IUTcQdSMWbO1luZUi27IM8ZsXwlEJ9DOpy7yha/R2L
	 4L1LmiQWjNmibzv3LgcK8Mtz/SOF/C4Q1Fc/GMVBanNMBbO9ICjBDMjXxWbL8wrf0WA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796051248;
	bh=XqcsuNcRpKVIgdXvdHBVU7mZ0swCmoA1FJ2+WVXq9Kc=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=kcnld6e5Bsb4a7AIVUrSIA1X3i9R70Np2tYzzNBeO9O0h9dz+WkQcn7kWfoD7nzDS
	 bvsnBKIwQo2kkQFdHH0K9g9tk0IzofOP99zkdzi424c8DQWpvL0FawKGM8zKACk4xc
	 vlsxYkvJnWbe6MebFoUuKPeLzkCLO9+mfsgPLmsOpyqljXu7voLmW0aFti6MZJuqvo
	 YF2HwH08zz+GTd2U7khl6WNcbqFTlvt45CNIrsr58TkXRu2KrMw3SCFNdA3stIK3OZ
	 13PSAH3+V7Ea96KQS3OoHaGorQ9SyCbrUtaGiXH8BXvFeQmx2FvUBV86/NnAg+NC0z
	 lcqsvA9by0pRg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 20C4980CD9;
	Mon, 30 Nov 2026 15:07:28 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1A6AB325
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 15:07:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 08E3460754
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 15:07:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 99vN5C8ocYSy for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 15:07:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 011D760752
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=178.251.229.89
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=178.251.229.89;
 helo=mx.nabladev.com; envelope-from=marex@nabladev.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=nabladev.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256
 header.s=dkim header.b=bS/F0+R6
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 011D760752
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 15:07:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 392C810DB02; Mon, 30 Nov 2026 16:07:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
 s=dkim; t=1796051238; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding; bh=XqcsuNcRpKVIgdXvdHBVU7mZ0swCmoA1FJ2+WVXq9Kc=;
 b=bS/F0+R6AzTmkTdpAPpNMn4oloQ/fTT2FG43lx7fLAY++KpOqEaAHvA7BiFmMyVvEdMsQ1
 ejmc36nmRBUr10lqCYKQ/2Ttre/IMbJLo0sh/WrrJp50HY8vzi/NBOKyqTYk1dw+DMZFMj
 qXi/fYfzLwY3kuBExC/1qGL7D6AZ+8u90V1nFtyzsGaoUeJ0KMb8FWlzXMa+DF/23xtRrV
 c+VBQs9JuDJqC4XAqYoV18Sbp16Ow1/nD8J+tkup5kb7d2dQbpKM3UyyZe/NtZVSbWtKWM
 MqfquB9XzzF0hyTBrZNZ1ufXJ3zT9DzEb0wvkmq2YOE4zFoPi+DgMPvsLdsCOQ==
From: Marek Vasut <marex@nabladev.com>
To: u-boot@lists.u-boot-project.org
Cc: Marek Vasut <marex@nabladev.com>, David Lechner <dlechner@baylibre.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Johan Jonker <jbx6244@gmail.com>, Julien Stephan <jstephan@baylibre.com>,
 Tom Rini <trini@konsulko.com>, Yixun Lan <dlan@kernel.org>
Subject: [PATCH 1/2] net: dsa: Permit operation with no PHY
Date: Mon, 30 Nov 2026 16:07:04 +0100
Message-ID: <20261130150713.137315-1-marex@nabladev.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Simple DSA switches like Microchip KSZ87xx do not have a per-port PHY,
allow operation without a per-port PHY.

Signed-off-by: Marek Vasut <marex@nabladev.com>
---
Cc: David Lechner <dlechner@baylibre.com>
Cc: James Hilliard <james.hilliard1@gmail.com>
Cc: Jerome Forissier <jerome.forissier@arm.com>
Cc: Johan Jonker <jbx6244@gmail.com>
Cc: Julien Stephan <jstephan@baylibre.com>
Cc: Tom Rini <trini@konsulko.com>
Cc: Yixun Lan <dlan@kernel.org>
Cc: u-boot@lists.u-boot-project.org
---
 net/dsa-uclass.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/net/dsa-uclass.c b/net/dsa-uclass.c
index b858b439d86..613192d86fa 100644
--- a/net/dsa-uclass.c
+++ b/net/dsa-uclass.c
@@ -296,8 +296,6 @@ static int dsa_port_probe(struct udevice *pdev)
 	port_pdata = dev_get_parent_plat(pdev);
 
 	port_pdata->phy = dm_eth_phy_connect(pdev);
-	if (!port_pdata->phy)
-		return -ENODEV;
 
 	master = dsa_get_master(dev);
 	if (!master)
-- 
2.53.0

