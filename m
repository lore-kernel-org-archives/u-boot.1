Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1963606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 11:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wP4buVs4;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=8Z4w5IMz
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id ABDBD80F2F;
	Wed, 23 Dec 2026 11:53:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9TEhFKUWMD9H; Wed, 23 Dec 2026 11:53:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8F09180F37
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798026805;
	b=KyyVvq6cXU0AUckD4QM4Jh83udRzLDcUJsRbp38hbW6H+szVyo6xO54ZGJoCj7NBo4aZ
	 YQpCNbIbNMLYzNbHwC5nB2p+ZcTcEr8TYUcK5A6CZjxTJDYpocWxtNPdL/8TARXdiwnSd
	 Nx2OU9RvXVtPeBqz5hkJEt1/LJHYfvSIc8d4k+ms2nOfHCylqDHJB3bGg8aZw5AOyPUer
	 r7ng/cUgR4ULZvelFL3mFtRr5IsNV1fscXWtRBVpwH46cz8p7aFjFBjjcRALwmGz9qvTI
	 ZoH/SEDkdMl9h4XWV8ZMmVXVtt/y5/n4MXWBlngVOWcLpjL9TcrBDA2aO70JR1RXg1g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798026805;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=qcJ/XjzTSfg5Q6JKJUl+/wGhrnbligXF9sovmhvyAGE=;
	b=c7+zlWC1JaaO/ABGk/bW/zC3vxd34aXrXqFNZGo2JiqJwvVhkJNoemDXNTuRi79dWpl2
	 94nf8LSEj+iHbq62icjXRd2KiFMaQtQqZkgMyvRjo4VJNBL0ZLG/fbaW77GX33NFaYZ7C
	 DveGNzjIyW45c2C7G1fVMS4HKZnY6p1Sq5hZHLlDZuWZfaUdmFBhB9mtOFuU7MVFyJgL/
	 +FzxIz5gsvRWwZzNhJzjve+s0tLerfdtBNH/7ZyaHfRWGf5oYqZaR3Xp52AlGaNZyK+vB
	 lCnQEgo2b0X8wg49mRBLvPSYlMbV9XknQtpYm7mrjSMc6RJGg7PgG9pCA0GnP3WWzUQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798026805;
	bh=qcJ/XjzTSfg5Q6JKJUl+/wGhrnbligXF9sovmhvyAGE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wP4buVs4pjsPpiApoyr1lAkS72yU5w0H6TyuqJbCC3FYGSWQi5rrEz7gL5M9RdqL0
	 T9cKd657KmJeOigpNU5Cujh6QXcjaeLqnyvKgNdS29ley3fCVVSjiBKn0gAlsKYbSM
	 J8HIDfx09eYEXXMsUQRXOmHPqvgpFnv6PCFIrMdhc41T3lebIQPHhGvsQr+yL3L2dF
	 I0D58SOnmJiwDjFYs+UAAZYEATy9L1rHm2WL+cDfmRIVWiMv6OIMSt2fCasanhW+rC
	 GyL6lmFi4qEVU7fajQkk4Sq325IHtG4ox98UiPIdudRYCttWANjN0MDvMsHBeaHyuM
	 XaJYHiq3DUeLg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8F09180F37;
	Wed, 23 Dec 2026 11:53:25 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4957E352
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:53:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2F4A860708
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:53:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MLrCGkmzKn55 for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 11:53:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2B82660687
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=alchark@flipper.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=flipper.net
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256
 header.s=google header.b=8Z4w5IMz
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2B82660687
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:53:21 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bdb7bf1054so12941735e9.1
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 03:53:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=flipper.net; s=google; t=1798026800; x=1798631600;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qcJ/XjzTSfg5Q6JKJUl+/wGhrnbligXF9sovmhvyAGE=;
 b=8Z4w5IMzjnhlDEDktLTYGxBdW5PRH49o665rpr/Snu+CKIXw6fJrAXCSAKBNljDoLw
 58wv/9qiLivWDULz7XbkEbmNp8zZhgQaohAZ7Kzc1Bdk9CpgGs1sAyNykbCidCie02XE
 QOgfMIxDs8+HR4tmH3LnLqbaeSwIFS6dy3Y63OjZkEqCHG9uSgeuI8nbffkiC6VN0FkC
 4V/eRHdnt3Tapv4yHy8jAAI+sS6kUnXKORyrWccA/1yFQ01CPCg4JtqOwZ8JzD902SWk
 OE591RsZqeKcv2veD0N0PAeqHWG7wu4xdLEeNV5oDljXG5ksVq6GimUwQ1vUsdcrg0I6
 aV/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798026800; x=1798631600;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qcJ/XjzTSfg5Q6JKJUl+/wGhrnbligXF9sovmhvyAGE=;
 b=tQG6xRm7Y1hwqjo87nGkxwsGoYLwFXjSsgbBg0R8G/pwgea14LEwjPovFTRc3qxd0r
 UQgqV4oYrIWOiZm4DTiMagQBpxZIV7xB9lBeDOpiwk4MPLTSTDiV/VeSacFRvg8Zt83+
 sw0jAjGD7JvF/UcD02GKD3uOQIoCVV0x9nA8wB1z0gJF9E2SzVoyAfiOpkiyeMhxA6Fa
 6FRiwhT1JpROg2gTIlDHbwFEbPKTun7cMLBVauP+dWyABaDKaTgvZrdsfVPhjyGTErSI
 JEgkqx31dkh4bbnelIJ5luzmFORjmsfzmv+q+chIoWigL57zRyJ3j8Wqba/diYxkr5oM
 FOeQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGYd0L5Fm/R+VislM3zDPpdy+Ukc5IUEL+Xzk261ZNcXoyIC8mUPPqke4jn4m6ek+bYLmLcHMI=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGRFGWC9nz6zbI//xRkTvnua6hN7uTM6r9zB4GB3RMNmkscjcUL
 7z/Z64LuqGHD9nb23E+BTwRzAOzhvBZ6ZV8gWdlBFzNm72GAXZBQKuHdhmO4dmqNrhM=
X-Gm-Gg: AZFdTZd4OVFxREFgMTZCw0oq8mdjN5Oh8M3SySI2E/hzSZHErjSlIJzxnmHMmAe8QwQ
 029+0M0H2oWFwkWfL05ntmfXuAw7y561ZxfY4Eo9fyBeeKL37Ckxouf3i37M9H8UozU7nuKFzVa
 BtVxedSxavihfnYIw/ZNIE6WZsKYuHBeTJAMTqNOS7DIKpe+UftxgmSttyquKm7BDLWIwh+h6xm
 sqonIReW32br7eoaQiL7lf+bNcWv45f3Y7Q1EYr8Jzxzr1i8WFi/kxXpVIXHgwnY6kODMmxdwT5
 JRFwdtxegU383CIL2GkVebqYlzOJyt/QpL2FEzABBJ7pc0+v2CD0pxZ2Du1AzBqudw5XpB/fidM
 lxUiLW4BljD2DWtqyO9T9l0H7u3BWTLYSdbuaBPe9Df2rBP2v5LevnfSqKPHoJ9DfOex6R07nWF
 VafzPTIgNZsfU5dI2upogTBc21fgVacwkVv111VALSx4htNXgg3hUeyn5eG6HJ/7RxH5c5DSjBH
 d1dBo/374WBb06VB0lPYnoUJXCImuBgdv5Cj6iWbnMtJQwvPvjb9OtmenuJK7L3z6yRIFzLvQQx
 MI0j6O/F642ajigFLi0V/6dToFG5Gc0CMEcPubTxnoJjURST6FlBCB3mdEIzZRMkXKp5fcMU2pR
 eyVnukCU4+FsdI+mYKawl+wypMajh
X-Received: by 2002:a05:600c:8b74:b0:4bd:c7e8:ae1f with SMTP id
 5b1f17b1804b1-4bdcf89132emr91511645e9.6.1798026799839; 
 Wed, 23 Dec 2026 03:53:19 -0800 (PST)
Received: from alchark-surface.localdomain (bba-83-110-133-2.alshamil.net.ae.
 [83.110.133.2]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda46af74bsm264279475e9.2.2026.12.23.03.53.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 03:53:19 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Wed, 23 Dec 2026 15:53:01 +0400
Subject: [PATCH v2 1/3] nvme: Declare the PRP list as little-endian
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-nvme-fixes-v2-1-11f468f7d44c@flipper.net>
References: <20261223-nvme-fixes-v2-0-11f468f7d44c@flipper.net>
In-Reply-To: <20261223-nvme-fixes-v2-0-11f468f7d44c@flipper.net>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Bin Meng <bmeng.cn@gmail.com>, u-boot@lists.u-boot-project.org, 
 Wenbin Song <wenbin.song@nxp.com>
Cc: Tom Rini <trini@konsulko.com>, 
 Prashant Kamble <prashant.kamble223@gmail.com>, Torsten Duwe <duwe@suse.de>, 
 Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1523; i=alchark@flipper.net;
 h=from:subject:message-id; bh=cWZ8BeF+2YcB7amsiAstD5kWpDugXqvypWA4SZQ+m6k=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRrb9N5sOInK1NS68TXxwI/v5GbtCTf4m7nCkXVS92vJ
 TXljtVt6ZjIwiDGxWAppsgy99sS26lGfLN2eXh8hZnDygQyRFqkgQEIWBj4chPzSo10jPRMtQ31
 DI10jHWMGLg4BWCqr9cx/FM1Wqb7yebEUsfLFwvONH7cJmgfsk6zX+1FzafUd57yd08y/BUX3HJ
 5gX+43Lt1d9YX5EfMyL4W9oDx1vUVxr/7ZUrEWTgA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PRP list is read by the controller and filled with cpu_to_le64()
values, but is declared as host-endian u64, which sparse reports on
every store. Declare it as __le64 to match what it holds.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/nvme/nvme.c | 4 ++--
 drivers/nvme/nvme.h | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/nvme.c b/drivers/nvme/nvme.c
index a7950227abb8..c18fcfb380cc 100644
--- a/drivers/nvme/nvme.c
+++ b/drivers/nvme/nvme.c
@@ -67,7 +67,7 @@ static int nvme_setup_prps(struct nvme_dev *dev, u64 *prp2,
 {
 	u32 page_size = dev->page_size;
 	int offset = dma_addr & (page_size - 1);
-	u64 *prp_pool;
+	__le64 *prp_pool;
 	int length = total_len;
 	int i, nprps;
 	u32 prps_per_page = page_size >> 3;
@@ -116,7 +116,7 @@ static int nvme_setup_prps(struct nvme_dev *dev, u64 *prp2,
 			*(prp_pool + i) = cpu_to_le64(prp_pool_dma +
 								page_size);
 			i = 0;
-			prp_pool = (u64 *)((uintptr_t)prp_pool + page_size);
+			prp_pool = (__le64 *)((uintptr_t)prp_pool + page_size);
 		}
 		*(prp_pool + i++) = cpu_to_le64(dma_addr);
 		dma_addr += page_size;
diff --git a/drivers/nvme/nvme.h b/drivers/nvme/nvme.h
index 7c6ed4d9b554..2b66358f4c81 100644
--- a/drivers/nvme/nvme.h
+++ b/drivers/nvme/nvme.h
@@ -618,7 +618,7 @@ struct nvme_dev {
 	u32 stripe_size;
 	u32 page_size;
 	u8 vwc;
-	u64 *prp_pool;
+	__le64 *prp_pool;
 	uintptr_t prp_pool_dma;
 	u32 prp_entry_num;
 	u32 nn;

-- 
2.56.1

