Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11AEA606A31C
	for <u-boot@archiver.kernel.org>; Sat, 28 Nov 2026 20:42:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WInJfrnW;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=H0/t6nqv
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A151A40677;
	Sat, 28 Nov 2026 20:42:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZRiWEFH_WzM2; Sat, 28 Nov 2026 20:42:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4F1E440645
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795898528;
	b=E1r3rJkDDub1Mp2a5E2wGju27H6Jnka6M/qZCOSZZ2wpO7Q0b+bYT/JLK1gHOvfbOPDq
	 SEY8jbUYVWBeF6yhTwUTqTOL2KbLErGaoqAbFqlGQ31EuxC/DAzJfXbY/Wscku79nzSPb
	 ZWX9sAj7RVBoJ+/sj3KNaCeiPg2qLCGBMfw9Eq+McGkBcth8qfbJQfE/JZzNuLYn8NpVc
	 Qk23glc7nMBCikxntDMCrVoQTfCcpkEYIrS1qmJ1I9QweMyM2oxfHeOFP9L6JYqe8l7e9
	 NvwAU8POcll3NYGwE6t1s2x6tHBkM5qLehcSL/aByP0A1Ko+YGIlHRi52W+W8JUm+Jw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795898528;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=PG2fg0q28U7n6027hxQW8jIoVwQ0gYQOF1+GG0w4q5A=;
	b=YnaURd/pKnu+agV5FsdAWmKXPeG0d6+5yIKOM1kVO3jeORLMUXzXjoSLDdgAopj9zFxD
	 CFoathXFmrfc6F0gMUK2UoQ9GxhVrHsPxqEC9kVSYCYtz3wXOLJZdMeR43k9ZpDFl/39a
	 LEjrrPkr/TqCgxLhG3Z+I6+NEpfVfBELGFMzJKZDkWDE3HdWmPby6TjnQfXOLnp08h6Dt
	 UAZDPOBm9EgHYbg1WkVzFXVU2kNlAFRZg3JEijCE0UXmlIi4eFW2qWlPI5BlfiesLsQC5
	 0dmR8X4JQqvyI5F+FtDGtQSYXYPNFJoM3qWGFPKNj4+bYkwIXS+70oiAH+xXPEI3Iag==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795898528;
	bh=PG2fg0q28U7n6027hxQW8jIoVwQ0gYQOF1+GG0w4q5A=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=WInJfrnW6Z9D2S4pb9Mh+f6EctS308zNLPR/ixkBz26mwWRxperPZ1UgGgzDsEoFX
	 cRjKeC5WfY+GuZqH+NYbuGUHnOogLfR99vB7WNf8kf5yrgLPzrFvxDtmvRoWvY1jJo
	 P5Hm29AjsoqAFvIbkOYsksmku0rpzEr74lxcOu32RuLdeREsXMIjZA3Vnxw12g7dO5
	 3v+eqOc8Sqsus/UktAcD7rw7BQayQHKt8QPpFVWErjNnD1Y5Irwnf/f1suDhEylncJ
	 gm4Xs7MyxIDd/3bbvSre69V5mFwq58WNL85c41gVLaDR+dVy4Co5KAz5f9TA6rUfXV
	 EROv7xmkEbdAg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4F1E440645;
	Sat, 28 Nov 2026 20:42:08 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4AB4C472
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 20:42:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3C46380DC0
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 20:42:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bVBRO-OnWm5s for <u-boot@lists.u-boot-project.org>;
 Sat, 28 Nov 2026 20:42:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 81AAC80DBC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::103"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::103; helo=mout-p-103.mailbox.org;
 envelope-from=marek.vasut+usb@mailbox.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=H0/t6nqv
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org
 [IPv6:2001:67c:2050:0:465::103])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 81AAC80DBC
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 20:42:04 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jcMdz6DpbzKmlc;
 Sat, 28 Nov 2026 21:41:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1795898519;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=PG2fg0q28U7n6027hxQW8jIoVwQ0gYQOF1+GG0w4q5A=;
 b=H0/t6nqv8Y+8yOBJFeOxUlWRSvV+IAIuB1SgCJCFgjoZgsUs2dLCrefdqkJF2f3ki81JwI
 xXcls4r0OQLjpmxZTXpZKK/4yM9yX0rA5/DUdjsNQAXWEFxA8MNFjms4w2c2KDq3Uoz8OA
 iRmsOkNdOcgGyMFmmAYdQXYCsz3AnhIyiIgXV1FgoUunAZ3Euv7Bw5bniX/Qo6RLjuw4Q3
 WdqGG1UDd3OUEpy3amYn8VFaH4od/MOHeP4gZOe9xbvjYueqNEJTl/BdI9LQOklBZ1G8Zw
 e6tbvd3DRwzPTXXb5g4IsOZMHEDatLhqbHSL5kC35sVWgmV3FrAOJdekDkKKVw==
From: Marek Vasut <marek.vasut+usb@mailbox.org>
To: u-boot@lists.u-boot-project.org,
	Tom Rini <trini@konsulko.com>
Cc: Marek Vasut <marek.vasut+usb@mailbox.org>,
 Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>,
 Mehmet Fide <mehmet.fide@screeningeagle.com>
Subject: [PULL] u-boot-usb/main
Date: Sat, 28 Nov 2026 21:40:19 +0100
Message-ID: <20261128204149.159935-1-marek.vasut+usb@mailbox.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: f409f14c43b50ebe7a3
X-MBO-RS-META: 657rgzf4hh7yds39y1mnk4qi3c6fgztj
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

One i.MX6 USB fix, one USB onboard hub regulator fix, and
two USB onboard hub device support commits.

The following changes since commit 40bafcab3bea0511eb3925da2f0fdc1df9758e3d:

  Azure: Move Qualcomm boards out of aarch64 catch all builds (2026-11-27 10:52:43 -0600)

are available in the Git repository at:

  https://git.u-boot-project.org/u-boot/custodians/u-boot-usb.git main

for you to fetch changes up to 70a81bacbd9b6b6d815f81dc0b9dfd7e96c84d7f:

  usb: onboard-hub: add vdda support for Microchip USB2514 (2026-11-28 16:07:25 +0100)

----------------------------------------------------------------
Fabrice Gasnier (2):
      usb: onboard-hub: add support for Microchip USB2422
      usb: onboard-hub: add vdda support for Microchip USB2514

Hung-Chun Tseng (1):
      usb: onboard-hub: Add support for VIA Labs VL817

Mehmet Fide (1):
      usb: ehci-mx6: look up the port number with the usbphy alias

 common/usb_onboard_hub.c    | 26 ++++++++++++++++++++++++--
 drivers/usb/host/ehci-mx6.c |  3 +--
 2 files changed, 25 insertions(+), 4 deletions(-)
