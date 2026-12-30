Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2FCE606A683
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 03:12:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zV58oOc/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ba3fOHaW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8700F80A87;
	Wed, 30 Dec 2026 03:12:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WYMRF5tNyfU5; Wed, 30 Dec 2026 03:12:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org ADFA78085A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798600340;
	b=S0jpZDgd9rUm3M1oI4pQ3kQjS3RqxLfc/RtOOrnR+EgcWdD0Mfl6zXCKUvWsvAwOK7vr
	 hZKrYziIYdaBclpjZ6mpe3uthTQrPmEgw0BUqqE5Nmu48hDYPDGTEeGMYSduhmXRajMof
	 nUjDVR/cq9iaKU2xOCByAn39661VKxCdwhMBlTnSl1GlpibqP8F3qgSeGf/VCGFb8IfI6
	 5Cxf6rxk+B7hdl91Ay6RMdsmx/KU39Q4eLoo/bnqqiCXgM+panA24oVjiK7xWmoJZinja
	 J0p3Q5isTrwo0mc+p6DUGzR+tet3I+EfWjHpa7d1Wtj6/Ys0BWZ/gg4sjlE2750/Czw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798600340;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=8tZeM2aZ2yA/36eGfOZ52sGodZqNcm8x8FB5M4k1/UA=;
	b=rIpdMh9WTiDfICD5ucKXBqMpxBxgH5hmxQTnXHDK3ivcHJ0Z0jfAxi0kyOXnIR/7+YHf
	 GTmrkBfjPVpqSpNCRpsdPmR3u3qTcwg3NfH0CcT0wco1NrOgrJ9JUIC21hcSZS9Z5n4Ho
	 mW/R8xBp4Wz1/bqRND7ek1AzYUyrtjJXu0yuKmYSKSNrHKB3gMXoaEG3AkuhvfAbXH0en
	 EOu8V5DR72jvlJkVZ2a/AY+67P+r3siyTDiWkfCWtFPC7qCMlKT0H5lRfXO35Anlu7jXb
	 vxxkp7MwjeQqjWZD/gWYOOqhbLjF+vwfoQlbIUV9sam2FnUGhItARBULdCHy6PUpWoQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ba3fOHaW;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798600340;
	bh=8tZeM2aZ2yA/36eGfOZ52sGodZqNcm8x8FB5M4k1/UA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=zV58oOc/NlR5IJnKXUYB2JlzkBEDwdienT1SZJhj+faDlUL1xewqz1l1XuR6sI6D7
	 Ytg1J92Ircwfz4h7snJ3+NGA9MU3EwqxlC5pfNnCY5EzlUPS5zMQull0u5RW6otrCb
	 qFk522Hk3vmcC3xpJopSY/nf5rLJpMeEA69wOx2asmJ2yFtcCHG8FlP1gYmzjBSALW
	 gwynaYNQPuZwh/mKih60WW+6MpQclKisOvGn8FEWqP0KNUTsQUh+67LVWThCs/T967
	 YYdPaw8naXNO56Pb9XC6e3v/9BWTNDybas2HiQVehfcVBBkzwGbWPcB8510IsXnAyP
	 3AgPnD2FHUu+A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id ADFA78085A;
	Wed, 30 Dec 2026 03:12:20 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C399D1A6
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 03:12:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B51B0807C3
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 03:12:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sF1tPV4lxeOf for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 03:12:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org EF92280795
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=devnull+iav.iav.lv@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=Ba3fOHaW
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EF92280795
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 03:12:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7018A60054;
 Wed, 30 Dec 2026 03:12:12 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id AEABE1F000DB;
 Wed, 30 Dec 2026 03:12:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798600332;
 bh=8tZeM2aZ2yA/36eGfOZ52sGodZqNcm8x8FB5M4k1/UA=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=Ba3fOHaWziPXjHV32J5OiKhAjATRPZ1c0OCzGNqWD3lswm9Oak34onFj7mXoLBPAh
 9Bu5J4Wo9hu0KpWB5P05045bSkL4qUK7qISPDRbR4EV5Kt456nRHnCn8GZFE1UCsOn
 ZdcimUrnyX8uM/498vH1zPGLuu5qS2vPmSWY69XqhqRuPTsv1L+eA3Z3oMfT1i2ohO
 up3sFoQuzYpDcZ9iXaSG71vdbuvnvqGN7AYhJzTr/mdo/KmNx+nkUnrdT69XSg2TlD
 eSV3ESkrOZIhZCrEIswivPUa90Ks298Iz1gkVWRaeVeWHo/WcgKXip3ot16pPCJL6s
 HRqxBLvALLcCg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 3B72A58993;
 Wed, 30 Dec 2026 03:12:11 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Wed, 30 Dec 2026 03:12:07 +0000
Subject: [PATCH 2/2] arm: mvebu: helios4: enable btrfs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-helios4-bootstd-v1-2-1236ecbaa98c@iav.lv>
References: <20261230-helios4-bootstd-v1-0-1236ecbaa98c@iav.lv>
In-Reply-To: <20261230-helios4-bootstd-v1-0-1236ecbaa98c@iav.lv>
To: u-boot@lists.u-boot-project.org
Cc: Dennis Gilmore <dgilmore@redhat.com>, Tom Rini <trini@konsulko.com>, 
 Stefan Roese <stefan.roese@mailbox.org>, Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=803; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=9brL8gbtw2PA6N8JrJIkQa5CXrW1DmASXsSxMbhWOUs=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNkmZZ2pPlNF1p6fe7+buen8DvEFi7dsPD3RaOv5STIRf
 TNOrH/1p6OUhUGMi0FWTJFlwiGNWxlLrv719zB/ADOHlQlkCAMXpwBM5NsEhv+uu9N5dKWvzmJ/
 +kp107L4VZevbX80n0vke255ncidjb9+M/wPi1u+emaQydQpbKemSXLMfZyivZxf51bECbW5Ms5
 dRW5sAA==
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Content-Transfer-Encoding: 7bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: iav@iav.lv
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Igor Velkov <iav@iav.lv>

Let standard boot find a system on btrfs. The btrfs support selects
SHA256, so drop that line. The image grows by 66 KiB.

Signed-off-by: Igor Velkov <iav@iav.lv>
---
 configs/helios4_defconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/configs/helios4_defconfig b/configs/helios4_defconfig
index 9df0898f7fb..fe33bcd5f01 100644
--- a/configs/helios4_defconfig
+++ b/configs/helios4_defconfig
@@ -50,6 +50,7 @@ CONFIG_CMD_TFTPPUT=y
 CONFIG_CMD_CACHE=y
 CONFIG_CMD_TIME=y
 CONFIG_CMD_SYSBOOT=y
+CONFIG_CMD_BTRFS=y
 CONFIG_ENV_OVERWRITE=y
 CONFIG_ENV_MIN_ENTRIES=128
 CONFIG_ARP_TIMEOUT=200
@@ -82,5 +83,4 @@ CONFIG_SYS_NS16550=y
 CONFIG_KIRKWOOD_SPI=y
 CONFIG_USB=y
 CONFIG_USB_XHCI_HCD=y
-CONFIG_SHA256=y
 # CONFIG_SPL_SHA256 is not set

-- 
2.53.0


