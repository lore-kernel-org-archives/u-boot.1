Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EEB5606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 11:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=oOdGUbc/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=jJY2hipN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DA58340CD5;
	Thu, 10 Dec 2026 11:33:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sMAPgoNGjaEm; Thu, 10 Dec 2026 11:33:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E80A74046A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796902401;
	b=Zg2EkReun5QEzVS6MKTt3ht4X3TQQNc+UT2GvT+iUxvtMryp0K2Me6ZIbVkDCzuRhRNN
	 re/vR5u2tPUbJtwzzs49LcmGMdpsIR+M8R1I7L72DrjLE4e9pwn39DqTDDqDiM0d037Ou
	 4NgC+t44I4q56wPxTJroVzM3/7KcqiZkZRmIPTNFj2h1VjuBHsisLvZHunNDhVALDMnSm
	 gumhz9L2EqCOh/CX11kjb7YDFdnLlwev7PrVAoljLuv6gTf20MYb32uecG+sljYTMzuiu
	 ZHUpxvf2GBoNJVjdEggWRBuB7hy+4iPVYRsdyxx7NI+CjBPGWZMJSWYnEHSxopFf4ew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796902401;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-ZohoMailClient:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=NW2YeNtJqnVxJCSjE+7kMv9dQAXNCZ6MJyPQ3+qmu0M=;
	b=L/AS7NZhhmRh7HJeUjW3XhFvMpkNpBg5KQ1wTofV4imjLEPry4d1oCWmjaaE8hEUrWG0
	 71FlMdFNX48XzNCf0zQ1vJBGC+/Bvh/PWpSorcGCcbZVE7OD4M1rEthwdxfX4S7KmTty/
	 lON0iDqwcdgSsvJGd7olikR8wh09ikI4l2M6at3/4MFLgmDiB4n7YTTq7+eDefNP81c+E
	 Q2NecdtN4ma6QkaxCk0AgaRY/4o42d0BEtJU+jAEH27kxx7ggImE1ohf9JuRc+fCDFrnR
	 fjSJZaB1osvK7uwtSz+nYvoWmkfwE1tjgZ5tZzzzP+lIBTiIRQfi70rZUPBQA0A5nIA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796902401;
	bh=NW2YeNtJqnVxJCSjE+7kMv9dQAXNCZ6MJyPQ3+qmu0M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oOdGUbc/M59noZcakpcqu4IQiZkJEHsysx9D8Cu9C9h0L2rhEEwrkLvmqYOAZA0qr
	 qolIHiva+nIfCujsTpwmOLFUhiPXQc5gvBrGFvljXtXnK/UHdEwYfc5OYdAxWGPuhR
	 OgJ1JQ3b3wzQnGXKRKjjGeNrXZ4/fQNJwUAGrhWQVlOv3O56FXC2/KhyYEPfdcw/WL
	 OgOon4eN9wx1Pt836kSgTzJC9T6uakCIryEw1LTnge2jjoMAZI1ttlHStTBEzZ8AAT
	 6lo7+lfAMaSsj2CVTRLgLw8Vc3577MSALkrWqMXD+VpUzXeeahue558GmevGomL7hA
	 p/hmPnnzmCOmg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E80A74046A;
	Thu, 10 Dec 2026 11:33:20 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C944D111
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:33:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AF02C81FE6
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:33:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9GPiHbyR80bV for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 11:33:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D637B81FDC
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.182.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.182.15;
 helo=sender5-op-o15.zoho.com; envelope-from=junhui.liu@pigmoral.tech;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=pigmoral.tech
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech
 header.a=rsa-sha256 header.s=zmail header.b=jJY2hipN
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com
 [165.173.182.15])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D637B81FDC
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:33:17 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=jJY2hipN7MLuL9vXQXcpg0J+job0uAufZxpYjHwzdEPfwZj4r+PZO8FVA8Y+9dhLXpoLNpU/isI/5rs7kCpj9Ijn/vMYAa1IGgVTvyPcxbly5eb3/7sejKQYWyijwGtgPTNaLe4DkPe7htkq/mEhcl5ZRVdTvFFwz1zcDqgd5rM=;
 c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1;
 bh=NW2YeNtJqnVxJCSjE+7kMv9dQAXNCZ6MJyPQ3+qmu0M=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796902383112250.32160362573757; 
 Thu, 10 Dec 2026 03:33:03 -0800 (PST)
From: Junhui Liu <junhui.liu@pigmoral.tech>
Date: Thu, 10 Dec 2026 19:31:08 +0800
Subject: [PATCH v3 5/5] doc: spacemit: k3: Add SPL build instructions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-k3-ddr-v3-5-291af23695f7@pigmoral.tech>
References: <20261210-k3-ddr-v3-0-291af23695f7@pigmoral.tech>
In-Reply-To: <20261210-k3-ddr-v3-0-291af23695f7@pigmoral.tech>
To: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, u-boot-spacemit@groups.io
Cc: Tom Rini <trini@konsulko.com>, Yixun Lan <dlan@kernel.org>, 
 Junhui Liu <junhui.liu@pigmoral.tech>, 
 Guillaume La Roque <glaroque@baylibre.com>, Bin Liu <b-liu@ti.com>, 
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 E Shattow <e@freeshell.de>, Eric Chung <eric.chung@riscstar.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1932;
 i=junhui.liu@pigmoral.tech; h=from:subject:message-id;
 bh=1C2MLK5CHHi8egIsbY1eOZ0G4+fRT6gCGba38shfrAg=;
 b=owGbwMvMwCWWvDb1VEXc8j+Mp9WSGLKleg/Wnlu8lEmePylH82JFxfplggwHXOPc3Dd99D51M
 Cxlu9j2jlIWBjEuBlkxRRYuf/F/1jo8344ItN6HmcPKBDKEgYtTACaipcDwv/yn8leV31OKNh+8
 OD/wbusDld8B/Lk1S9dNdlf8Mb3N4SvD/4Sm1jUnPHhtlbU2TdnhaPZq9cHr/gkGlRt2OE9oX8+
 6kQkA
X-Developer-Key: i=junhui.liu@pigmoral.tech; a=openpgp;
 fpr=15B30CC69C4BF0CC3C08F85A2A90CDC122DF37BF
X-ZohoMailClient: External
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document how to obtain the DDR firmware required to generate
spl/u-boot-spl-mkimage.bin.

Also switch the OpenSBI repository URL to upstream, which now includes
K3 support.

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
Tested-by: Guillaume La Roque <glaroque@baylibre.com>
Signed-off-by: Junhui Liu <junhui.liu@pigmoral.tech>
---
 doc/board/spacemit/spacemit-pico-itx.rst | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/doc/board/spacemit/spacemit-pico-itx.rst b/doc/board/spacemit/spacemit-pico-itx.rst
index 18d11d6671b..8b3bf4d202c 100644
--- a/doc/board/spacemit/spacemit-pico-itx.rst
+++ b/doc/board/spacemit/spacemit-pico-itx.rst
@@ -19,8 +19,8 @@ Tree blob. OpenSBI may be first built as below:
 
    .. code-block:: console
 
-      # Clone OpenSBI fork sources with K3 specific patches
-      git clone https://github.com/spacemit-com/opensbi-upstream opensbi
+      # Clone OpenSBI
+      git clone https://github.com/riscv-software-src/opensbi.git opensbi
       cd opensbi
       make PLATFORM=generic
 
@@ -29,14 +29,18 @@ Tree blob. OpenSBI may be first built as below:
    .. code-block:: console
 
       cd <U-Boot-dir>
+
+      # Download DDR firmware
+      wget https://github.com/spacemit-com/spacemit-firmware/raw/refs/heads/master/k3/k3-br-v1.0.10/lpddr5_imem.bin
+
       make spacemit_k3_defconfig
       make OPENSBI=<OpenSBI-dir>/build/platform/generic/firmware/fw_dynamic.bin
 
-This will generate u-boot.itb
+This will generate spl/u-boot-spl-mkimage.bin and u-boot.itb
 
 Testing
 ~~~~~~~
-Currently there is no U-Boot SPL build target. It is required to use 'FSBL.bin' vendor
+Currently there is no full U-Boot SPL support. It is required to use 'FSBL.bin' vendor
 board support package SPL for DDR initialization and testing u-boot.itb. Please test with
 fastboot command via USB download.
 

-- 
2.56.1

