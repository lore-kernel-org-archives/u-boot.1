Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D53DD606A321
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 08:35:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=h/YnFqU9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b/KdKo6I
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AD85040F04;
	Wed, 16 Dec 2026 08:35:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K7B6WOli8VPD; Wed, 16 Dec 2026 08:35:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E74F040EEC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797410128;
	b=szUc3boxid960gfkb3kDXtBSSt8+9lmpGzqtY3Y55x5kDZfZpDacNFOkh2Ck3eKHjkG2
	 Kby5Qhk3qbqvFFx0O+GRdZQICttz9mO8PwzrIKUXly1pLrg691HK4C/3V01XnA8yFkpNz
	 9J+rQMZ2B5OVwIxhd6RPcQK1XOZEXNGV/O3U9SevgJxSN+0vVLcUU6Hrnm53Jn7lto/8Q
	 FT9+RAhF9rmIqrMoGarQVthIAFQGbfDhlx86r7edow4Fkcg2M2skMTspwqgzjjMsYUVmS
	 1HpFHGRArVMryv58KYYQkiF4ETD4fAoOaucByqJdH7BXmWBm2ZqBJxn/lin/quJqzjA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797410128;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=0K2flg27eQ4a/U9hYJ3d2mZ+lT3gFdGiVuNsPOhtSnU=;
	b=qW6baTxPVWWSW1mIZ37Czp+gWBEgb6aL5zcQ7WQ/p2eLG4Mv6K2hMMRJU4C0PSvqsqhe
	 sr9iuXtBH167q/3WqecnCAVNY6Z24kXZrVNoLSuG9Z+BqtUNxIk6uN+Ls98A0lPPVNVyV
	 62nrTMVmlMdrXnpe+KbVNDwqmAK8c+MKfSKbGRszAM8JSWg7hxtuMWrlb8yFyGQBvuoh6
	 DPwXBPP4xcpZikc389KMA4cw7UqI4dLVZeYt8FXIhGjtkptTCVU32l6YMlmETLAqEoUVT
	 /p6/lU+2d/+KxvOHvW8PhRMUhRMP2GdZF/C8DjLbec011bTz/ja20M+YeRrLWaukszw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797410128;
	bh=0K2flg27eQ4a/U9hYJ3d2mZ+lT3gFdGiVuNsPOhtSnU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=h/YnFqU9Z+mtxXExePd+c4BhEJX7H6O5LuRquMIelPc7J+D9qtu4cm8ecWxuLDXvY
	 HBWIRTm27upGuZ70qVuACdMSR2SN/YQR9AUft7Rcr8CWcSil/b2Hu2iTRqEmtGZp0g
	 hm0XLQU8Ng7Y+qEVIvgMd/ykm/F5fgzP3CDy4pCu4Ap/xcRMv5KSyq+crU8USk2eAL
	 y8ysf86il2B9tNnvdb+06sJbjeW2NTsZ8+yFeREPXxuaSePdYY3JKUguZ9czlkw9WI
	 rxwRtvOsMs7Z0o5PMZWsBf7yGAblj4xUXc3HF89mCzWKYImqfeY3WJOVuq3BNdlINE
	 NvooIpnlo6MqQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E74F040EEC;
	Wed, 16 Dec 2026 08:35:27 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 655DF364
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5773C60AEA
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k71Kpml0Q9pt for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 08:35:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 601EA60AFB
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42c; helo=mail-wr1-x42c.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=b/KdKo6I
Received: from mail-wr1-x42c.google.com (mail-wr1-x42c.google.com
 [IPv6:2a00:1450:4864:20::42c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 601EA60AFB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:23 +0000 (UTC)
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4e8cea62795so816604f8f.0
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 00:35:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797410121; x=1798014921;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=0K2flg27eQ4a/U9hYJ3d2mZ+lT3gFdGiVuNsPOhtSnU=;
 b=b/KdKo6IOORm19ymwDFkRIx+L0huI/jBJi5+3IhCz0oh/OPnZnZtwAcR+l9zwuGGR8
 XcV8xnW9s61bli56fNmeBOUZd3oHIqQsOcOdE8lHk7aEp61/Kv1nD3N6JqaSwwNwUf6P
 UOMaiw9lX6BdZyFdxXNBLVkhoOVzLX+uAuF8uSfnehhZLecbxJBBBLQkAOWZGCH3rFIu
 xdGHQVJ7tVPxbZ4xmEziE9j7j6HkVSE1wFVqSXSrQh27K1q3/tjE+nmOcNbOIgJ8Gook
 17FMAHj3p6mE+1TEtN9DDyF+nFWSuVZGBBmbQ+ycEsW+0TmD18k1cMGSA3iL9fElsS0K
 H2sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797410121; x=1798014921;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0K2flg27eQ4a/U9hYJ3d2mZ+lT3gFdGiVuNsPOhtSnU=;
 b=rcu49dCrHcAxL/LZtQyNLBtwrOe8NoIpmDHGQv1DH0Zt8n3PkAyl2rE3FmAYsCu02i
 H+bdjUwM8zrnzpQvdWyAoxUbt6xNk9fgv2Ai/EbTkLeAU6+B5PB7qujyHgXCzCFgRNU9
 Z0eysM7ZkKb+/L+K5pBQTp+xr+QFL3nUyG+0Z6q3pivf5CE+XYsWWXeR/j5uOgnfZ5Hl
 1zCrzkanPHDqiujP7s8+wWnwLrQ5DVCQHERUgbvvpAWfqitYI0kxGBt5mkI/7wbc4zzZ
 cR3DYLYAUCeM/UsR2Rm5aaTYbiIOqBlsvG5JCN8377vi4hez/elXzdSXl1fhLt2tU/h7
 2Erw==
X-Gm-Message-State: AB4q+uFjr6FUcF/CVHIlopBvMDCk6KmT6LQNyZw5vjKPQBJl3lZvKGfQ
 UsbQHgb6MrxUnO9tl4VLHc37Rr12qJS3wLREi+a8norJXlEe0S4VUWyCwgerL4nL7Ew=
X-Gm-Gg: AZFdTZdCL21TyHfOhLb/rmYsNIna1qtQB5x20SaZC5L7EaQQusgABiAyJLMp9O96sHF
 nbhxk4GsfgE0eNywey2BBPZXqNTxtlwc6qCSHz9qyJ7/t7uMlA0EwOOEg/0fkcC+aTamc//5EKC
 9pWppxUSClgHIJFcM8nIC7FlfB+8bzIuT4N+/mFnQV1S9uzfe+2KGjdLwq5nIeZa47bXz05Vp8/
 r9s5TELTERjfAWRpqmaTPM9yFUJq4w0lPR95n31zrkkIGDnpzkVR50PvQ7IVfOYtyZf/1MPGiBb
 KBNhw3pkRjpWPE3xD5OtZpDq+T9LRxQKWDrcbnIjMVGlAcQQlT0Rbd5PV7rSk/xvhTbr5UGw9ub
 qTYrcux0kggi/UWMMRgZRUhheWa3TtWtTmr+FImklqCHw3g3fMjpX8oHiQkANb1yQDx2lC0Qyiz
 EV9wa93g1bMVLEXhPBNGYdqJBLhwJ6LU7FedHaMkMM3SOsBj+kUm/T3e6JppajK6W5dPiZk/pM9
 1RZ7asuJpIV/VCwgonMSCwCtNUVMDAhAwiRIs3dRZIHFDSXPMK04j/vm/ku0Gpg1OTp6r7YIgtu
 NCPd/K2eeJJu+ZCnPACYeuFf+tEmZct3lswzeDnCgNkkPcjZTJJ4kldEOdhSwNj/sLDA5mg7l7I
 FV5WZlYv2BZAjHajb8f5dzM5th5svPA6mB56ENxnBOgoUIRL7fKOroxa+lDG6YJgAEjy2fLwO
X-Received: by 2002:a05:6000:2b93:b0:4ea:8df1:6c09 with SMTP id
 ffacd0b85a97d-4ea8df16d02mr1821142f8f.20.1797410121158; 
 Wed, 16 Dec 2026 00:35:21 -0800 (PST)
Received: from localhost.localdomain ([156.202.134.12])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5ce08sm4058103f8f.21.2026.12.16.00.35.19
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 00:35:20 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: u-boot@lists.u-boot-project.org, Bradley Morgan <bradley.morgan@linux.dev>
Cc: Tom Rini <trini@konsulko.com>,
 =?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>,
 =?UTF-8?q?Marek=20Moj=C3=ADk?= <marek.mojik@nic.cz>,
 Peng Fan <peng.fan@nxp.com>, Priyanka Jain <priyanka.jain@nxp.com>,
 Qiang Zhao <qiang.zhao@nxp.com>, Shengzhou Liu <Shengzhou.Liu@nxp.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 Mario Six <mario.six@gdsys.cc>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Heiko Schocher <hs@nabladev.com>,
 Holger Brunck <holger.brunck@hitachienergy.com>,
 Simon Glass <sjg@chromium.org>, Bradley Morgan <brads@mainlining.org>
Subject: [PATCH v4 04/13] powerpc: mpc85xx: Use the private libgcc with LTO
Date: Wed, 16 Dec 2026 10:34:59 +0200
Message-ID: <20261216083508.51959-5-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216083508.51959-1-pepe.schlehofer@gmail.com>
References: <20261119133310.22732-1-pepe.schlehofer@gmail.com>
 <20261216083508.51959-1-pepe.schlehofer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The LTO link rules put $(PLATFORM_LIBS) inside --whole-archive. This
works with U-Boot's private libgcc, but pulls every member of a
toolchain libgcc into the link. With Debian's GCC 14.2, turris_1x_nor
fails to link with CONFIG_LTO=y: ld rejects the hard-float members in
this soft-float build, while other members reference __morestack_fail,
__tls_get_addr or __SDATA_START__.

Select USE_PRIVATE_LIBGCC for mpc85xx LTO builds. An earlier patch
adds the register save and restore routines it was missing. This has
no effect until a later patch allows LTO on mpc85xx.

Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
Reviewed-by: Bradley Morgan <brads@mainlining.org>
Cc: Tom Rini <trini@konsulko.com>
Cc: Marek Behún <kabel@kernel.org>
Cc: Priyanka Jain <priyanka.jain@nxp.com>
---
Changes in v4:
- no longer mention 64-bit divisions, which the callers in next avoid
  now instead of the private libgcc providing them

Changes in v2:
- new patch, instead of "Makefile: Link a toolchain libgcc outside
  --whole-archive with LTO"

With the whole series, all 56 mpc85xx defconfigs link with
CONFIG_LTO=y.
---
 arch/powerpc/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/powerpc/Kconfig b/arch/powerpc/Kconfig
index f20d58b4de6..b4883e00458 100644
--- a/arch/powerpc/Kconfig
+++ b/arch/powerpc/Kconfig
@@ -21,6 +21,7 @@ config MPC85xx
 	select SYS_FSL_DDR
 	select SYS_FSL_DDR_BE
 	select SYS_FSL_IFC_BE
+	select USE_PRIVATE_LIBGCC if LTO
 	select BINMAN if MPC85XX_HAVE_RESET_VECTOR && OF_SEPARATE
 	imply CMD_HASH
 	imply CMD_IRQ
-- 
2.54.0 (Apple Git-157)

