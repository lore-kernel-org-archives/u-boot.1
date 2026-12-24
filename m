Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF13D606A321
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 15:02:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Jqvy9v1n;
	dkim=pass (2048-bit key, unprotected) header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=gw2_bookworm header.b=JiqVi55I
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 84C0640BDF;
	Thu, 24 Dec 2026 15:02:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qw6OBZ0eqgO7; Thu, 24 Dec 2026 15:02:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D129C40BD6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798124541;
	b=UQ+lN2wEnY1krz7/WyzcsnCCvqexHoAiJL6UbxNhHHFYQjpIif/0DZtSWand6cx/MZRv
	 9eAaO+q6pTOHoGq/qQ+77qjzlFL3UFGTe5yJxm/QF7em7vqyGyBg/HAgeEIzaGUw6XWQi
	 VYzFpJmPexCRzuMXhC5bXHkQCRLnYap5l03qv7l9TrY6u9pNQcFoinaIJ2uP/Pd8ncZ06
	 T0zqFJpJQzp25CK6qCBzhYX8uTjMeZTSWABmYOrE6gvS8mxwoTNteJFS/7Pbr+hZzdx0t
	 KZoZLW3lkkfJLubvEI1mYlOs4CjJ32yaFEQhxlHgf54rD0yejGfwPrO2WAXIPcNyiJA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798124541;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=VOsmWMa88By/7fx7B2sLyk3eyPUo5NZ812FQy4bAWlk=;
	b=b/cqOLvf280ivEt2nk8As8Zz3QlDuMd9CBGCXJTr9QJZvBSP9vQhqanuIZrCKTvYFa53
	 CNuaRN37IQ3N7umGD72jmaAnaXI64rduaSiEF9kRntNfuukTXVdxcXwt9ub6PIy4HtMyV
	 xHUlgtBERssRzMvhtX1ew3fs3W6BnkcabT12I8TIw21F4BCK63oSzi3kI6/vbMR6WvBD7
	 mMHnO0ziHh7tvVGxre9UnPCDn/eEbM8kuVZwNxm6Ee09IpO3EdTQsB746kfB2JfLR+S5M
	 DBkSe8JfGiaqNZCft/EFOyPzjfQAb0PUEZlX8Y3II1InFIWHi/LYjAkoB7FO0dS6jVA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798124541;
	bh=VOsmWMa88By/7fx7B2sLyk3eyPUo5NZ812FQy4bAWlk=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Jqvy9v1nNrDHhEs6hOeJCc81fMEoihCByA9zgilU+iU79+OiErryVMK3TF4QRq/A8
	 T1tH+tm6d3s51MBU5v/Xmpgqux6XcUg0bH4yPwkOxETP0DwfTW/+TepMa9S4Dxubiw
	 0Fb66MGQQ0QosHJllQ/y8IvPoBWzlwmfY0eBd3qwBArX9P+7KVGL7rumlcVRFKKOBN
	 NMCqPTpNtnYwbXzgrS745fffwG61NwRDBL8nbSC/C6U39F3GfviJ7/pIJgvTxasLwP
	 L7AcCqYpaIF609PafdhEViV88nQqQ/e+H+SBLrhPQiVjkz39WnT+kKBVf4hGWftJ2f
	 NdenGozB8tzWw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D129C40BD6;
	Thu, 24 Dec 2026 15:02:20 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0825E3C4
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 06:49:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E28A24008F
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 06:49:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 24qY9HgsAqS3 for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 06:49:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org F190D400CC
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=35.74.137.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=35.74.137.57;
 helo=gw2.atmark-techno.com; envelope-from=mizo@atmark-techno.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=atmark-techno.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=atmark-techno.com header.i=@atmark-techno.com
 header.a=rsa-sha256 header.s=gw2_bookworm header.b=JiqVi55I
Received: from gw2.atmark-techno.com (gw2.atmark-techno.com [35.74.137.57])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F190D400CC
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 06:49:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=atmark-techno.com;
 s=gw2_bookworm; t=1798094529;
 bh=xFIzdonIJD67YpqW/eseQAd7sR0gTJx1+Vc9BpChb64=;
 h=From:To:Cc:Subject:Date:From;
 b=JiqVi55IcOIXzgKzOQqgVp2IjoTRHqiWk02T8IVZTD/Dod0DqUqtsz8ll3LwvwNDs
 iDPCx6jmVzAQeIFTTBLM31vF3kbg7KiEtWUadKQVkHowsSe+zaWKQM3PS4PjsRBa+O
 o6wqCBJTsAoO/QGJkEjizDRRWjHqCSciycbRMz30O1OQ7z//ocquXuBb9WCxnqpb7r
 81CdanFve4x4itrAbfw4RpJKS5OeVNN2bYN3F1XIGXUEO6UDQXdJkklLSChAeSWPOk
 26BUNCaoAnRAOwu3ZQokt3OmgW0PPGk9eDkCLWZ/BW3c8MCuTAOobucC0eg0+htVyw
 LqT4qPQedjLKg==
Received: from sv-prius.atmark-techno.com (sodcd-04p2-40.ppp11.odn.ad.jp
 [203.139.65.40])
 by gw2.atmark-techno.com (Postfix) with ESMTPS id DEC80177;
 Thu, 24 Dec 2026 15:42:09 +0900 (JST)
Received: from PC-0139.atmark.tech (unknown [172.16.20.15])
 by sv-prius.atmark-techno.com (Postfix) with ESMTP id 76E61C0232B;
 Thu, 24 Dec 2026 15:42:09 +0900 (JST)
From: Daisuke Mizobuchi <mizo@atmark-techno.com>
To: u-boot@lists.u-boot-project.org
Cc: kabel@kernel.org, wqu@suse.com, trini@konsulko.com,
 linux-btrfs@vger.kernel.org
Subject: [PATCH 0/2] fs: btrfs: fix symlink target leak and recursion limit
Date: Thu, 24 Dec 2026 15:42:07 +0900
Message-ID: <20261224064209.321099-1-mizo@atmark-techno.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 24 Dec 2026 15:02:11 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes two issues in btrfs_lookup_path(). It frees the
symlink target buffer after each recursive lookup and enforces the
recursion limit set by the caller.

Daisuke Mizobuchi (2):
  fs: btrfs: fix memory leak in btrfs_lookup_path()
  fs: btrfs: enforce the symlink recursion limit in btrfs_lookup_path()

 fs/btrfs/inode.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

-- 
2.47.3

