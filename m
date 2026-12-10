Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B33DC606A31D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 07:28:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Hwu48Rn4;
	dkim=pass (2048-bit key) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=KXyDpzPj
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 21F6281EDE;
	Thu, 10 Dec 2026 07:28:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zeYWycz5irxF; Thu, 10 Dec 2026 07:28:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 07ACC80D5C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796887730;
	b=bxNdkHiUn0GpPvY4Ch0dgu+M6aK1X/owggfuNVh3WhSjPqOwbipscMzlEY5LEz6l7fqZ
	 ifA8Oz+lU6NE7nU7YJx43ekdUiy6FdrJz3VmvrrYmXusefk/yuFoknXZ2s1qLkxm6eDcJ
	 YRkBw1I+rQKtCQIn3k8tAHonVhmUW0Bd9cmGLcBbWuuTLdwFyR1HBFQ3+kFT2yp6gMq32
	 pRcnHUZ9CXCPkR+/NCb1KkKDdDXTgpcm9b00aWTml5iPQDOA7TUr+wH9AiRVH1oevFG2K
	 tkmKfnrs20nM1Us4DNWBckTYpnTCI2/IDW4anyNKcr/lZxIs7IwIuDURlIMJ9kfE4sA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796887730;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Virus-Scanned:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=P/IaXcnFe66I6lv0YFXy7CGrOWqQlaHlRuSbhXMVeEc=;
	b=NqZFp2QqUcMT95nktd/akm8/OHELiIwp0LccuW+lkmA38EhlJ8HLRAab1KRx1hCeCu48
	 5vRdS1mwlXN37X2B/eKTCazVm0jNOvqUZxau8l+eaY88KVln7HJqqD6pa3/344/wFyUF/
	 +hBZs9P5nONbHDvxnTCHTJ/Ix1kK2udWIPZ+uRZJLki5sa6MPJZSHZRXpOuRUBsqNLgdq
	 vl0769uwLU57pyNSeWFwJoPGmYf/xZkDnkuyM5Mj4+6WeXRfBh9s+SV6AKLJHS0YUPKAR
	 oXjhYLa4qW/gL2hAzB9Gt67O4H1IDmWw5Co4dMc1EGIlKHN/D79tHLFjCrl4AN6FDXA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=KXyDpzPj;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796887730;
	bh=P/IaXcnFe66I6lv0YFXy7CGrOWqQlaHlRuSbhXMVeEc=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Hwu48Rn4tymM7yqS6lrASLx5M79ridRc0WKSpeMFzFcsrUH73HMfGtC7h8dCzDpLF
	 Lg8QzULNcHByyqKez5uMj59y6KNyPHt2XPbq70fsS1HdvHBq+p085UbqhblS/RwZzw
	 P9dBSg4UeaT0H31X4RS5/nnxKIaguADat/kgnmoS+1tnp6LvDj6dUrGZe2u/JYEdx5
	 mILHLehrQqsuLGA1cD8/WeVpiAkuME76Vm9B2L0/pFAjleZXz8vFK6y3kzHuWJ2c9w
	 3vWBijnIl8dxkkPKPvXjJFmoMk4tPgFRa9eAx60kNd54yI5E2lmlHk2cqe8HTpouRq
	 CcqC4cosIZKGg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 07ACC80D5C;
	Thu, 10 Dec 2026 07:28:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 51F22426
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 07:28:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4F63280D5C
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 07:28:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DNIzgrhCiP0D for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 07:28:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8CA4B80D36
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=188.40.3.216
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=188.40.3.216;
 helo=www537.your-server.de; envelope-from=max.merchel@ew.tq-group.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=ew.tq-group.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=ew.tq-group.com header.i=@ew.tq-group.com
 header.a=rsa-sha256 header.s=default2602 header.b=KXyDpzPj
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8CA4B80D36
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 07:28:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=ew.tq-group.com; s=default2602; h=Cc:To:Content-Transfer-Encoding:
 Content-Type:MIME-Version:Message-Id:Date:Subject:From:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References;
 bh=P/IaXcnFe66I6lv0YFXy7CGrOWqQlaHlRuSbhXMVeEc=; b=KXyDpzPjgVsQ1hT8GSwzEqaxPa
 5lEkdgNy3psWYYhPuC77JROAcZlNch29lZBqGAAV7QAF5Sj3hMtTP0FoTVuIrUIuocMW7ex0UictH
 NBbw8wNEQvSYYM1A1pBf4YD/jXiOF4ozIK5ZfcOA26r3BZOMJXEcc6eCzPFe4DebYPK/6RdTWEhzz
 8m1IaqnyonR/s496Cim7jBvqJf8SvxzNYu+NxwPnVZv7WDvIfamB1EFDsmAVy2xrUDqthQKsEZE0j
 9dc/aRzwinruEhrtdEfp+MudST48yn83ebeCqJ0umHko6ipQrfuCLYgSdyqKvUbesarlbAFIuyK8A
 KRgdsssQ==;
Received: from sslproxy03.your-server.de ([88.198.220.132])
 by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.96.2) (envelope-from <Max.Merchel@ew.tq-group.com>)
 id 1xbYZz-0003fM-2e; Thu, 10 Dec 2026 08:28:38 +0100
Received: from localhost ([127.0.0.1])
 by sslproxy03.your-server.de with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.96) (envelope-from <Max.Merchel@ew.tq-group.com>)
 id 1xbYZy-000I03-1j; Thu, 10 Dec 2026 08:28:38 +0100
From: Max Merchel <Max.Merchel@ew.tq-group.com>
Subject: [PATCH 0/3] tqma6: add uuu config
Date: Thu, 10 Dec 2026 08:28:35 +0100
Message-Id: <20261210-tqma6-uuu-v1-0-6b6d2fa2a91d@ew.tq-group.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MD3ZLC3EQz3dLSUl0zExPzFHMLc2MTAyMloPqCotS0zAqwWdGxtbU
 Awx0/i1sAAAA=
X-Change-ID: 20261210-tqma6-uuu-6447d7873402
To: u-boot@lists.u-boot-project.org, u-boot@ew.tq-group.com
Cc: Tom Rini <trini@konsulko.com>, Paul Gerber <Paul.Gerber@tq-group.com>, 
 Markus Niebel <Markus.Niebel@ew.tq-group.com>, 
 Max Merchel <max.merchel@ew.tq-group.com>, 
 Alexander Feilke <alexander.feilke@ew.tq-group.com>, 
 Max Merchel <Max.Merchel@ew.tq-group.com>
X-Mailer: b4 0.14.3
X-Virus-Scanned: Clear (ClamAV 1.4.7/28206/Wed Dec  9 07:24:59 2026)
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

This series adds UUU support and convert the old README to RST format

Signed-off-by: Max Merchel <Max.Merchel@ew.tq-group.com>
---
Alexander Feilke (1):
      configs: tqma6: Add defconfigs for UUU images

Max Merchel (2):
      boards: tqma6_mba6: Check environment configuration before returning values
      doc: board: Add TQMa6 README

 board/tq/tqma6/README              |  38 --------------
 board/tq/tqma6/tqma6_mba6.c        |  18 ++++---
 configs/tqma6_mba6_uuu.config      |  21 ++++++++
 configs/tqma6dl_mba6_uuu_defconfig |   2 +
 configs/tqma6q_mba6_uuu_defconfig  |   2 +
 configs/tqma6s_mba6_uuu_defconfig  |   2 +
 doc/board/tq/index.rst             |   1 +
 doc/board/tq/tqma6.rst             | 102 +++++++++++++++++++++++++++++++++++++
 8 files changed, 142 insertions(+), 44 deletions(-)
---
base-commit: 9d2a4e13ed083af010db680e929481c309a46ac2
change-id: 20261210-tqma6-uuu-6447d7873402

Best regards,
-- 
Max Merchel <Max.Merchel@ew.tq-group.com>

