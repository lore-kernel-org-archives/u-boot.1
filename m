Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE298606A329
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 09:25:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ycPeoUYN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jTqdT8oG
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A7D4D82140;
	Thu, 17 Dec 2026 09:25:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id naJrezb0qZ9E; Thu, 17 Dec 2026 09:25:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BC0B082117
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797499530;
	b=Lq2QwRvgJ0el33Y8yTSpD7/JyzPgJh3+3RcQEDBlzbOrkRE0rqWE5M4Cg/zVFD9pcubH
	 q/bfMml2P/zChxaUWPIvV/tcEifhni8WFAb/qbvel+oOm/uP9+zjQqMlSXJMw6Y9kuDYG
	 nT6VH3BPZaF1kH16CBf/wWEkMyKVi8htOct4FT2m8zXdwFj0kuSdl3oi/X6k2FLIiCsv/
	 Z1kn6C4rQ2iiA0Po0NNttY8QtLHQny+TMR5J0QHrA7HtP/kCosVlnKohehQBPXtsUJcFh
	 3jNWAIV9Dt1D28AuD4K05kElmTDj69nlLl1zBZ87VgmfeLIST00C7O6N4cMPsugDbqw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797499530;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=l4eZJeB8kDSFhWY3J1gYknklgco7dFXwXBjUl6a7pI4=;
	b=qyMQAKlQKdtiiGa/jOmv5HrC7SarEND2Z+O86etG50tPK+Yi09tqSufolu31F3Px9YVa
	 Rbt2GWsoxOhDewYkzISK8nrxolQ+wYDLi4455YLEAzOZOigXDYabD4/upgTMSB3eAzcxN
	 VPnCN6b5+AkzTUBBGZNpy+anR+DFjThbbnop5iA6tHXpFzpDKlUEtUOtEKc7O62Duy6St
	 8MbHXP++4dx071n+YljWgAJU/AKJOrD7AV3Jh5eSELEVp1KLtkTsSTSU+++MLRLLQMb+y
	 o4SSNYP/G8g6jHpg+ejXHYiVDderBco9HHcFlCFKpmS+y655J+JXMyA/oCl77mmq4tA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797499530;
	bh=l4eZJeB8kDSFhWY3J1gYknklgco7dFXwXBjUl6a7pI4=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ycPeoUYNzL/xwVgOFiNOeWxUcWvMLKHChhKPk72BMMUTwo7pzcTXdH0DwooWefFhn
	 xe0e+jqrV+Jr47eJ2+flW+iNOavQl/QFndpOWj/3JR14CP5Abp8OOu4V7EhSI9ndsN
	 65FcYxNakvHU2e75ypL5GLuDYkyfSTG0TCrwLvVq1ZngCOFkcpNmoavSOCXOQVkczS
	 xrHuCLDxuzqZuYvaq/Zy/0DkuTZudLhvwxE/mbLyi24ggy3IHRBOijEOfcfJBUiukL
	 2u3taSdxX5WDi6ufMnfCqyKoP3Cd8rKaOlsmhqIC6GvED3MlfJIy0FkcivKIkNwfBK
	 A9Hf2B+ihLqyg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BC0B082117;
	Thu, 17 Dec 2026 09:25:30 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id DD36F111
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 09:25:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C2880406F4
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 09:25:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Mjjd08_1hxYj for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 09:25:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D2A804067E
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=mkorpershoek@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=jTqdT8oG
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D2A804067E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 09:25:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0C9C04028F;
 Thu, 17 Dec 2026 09:25:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F26D1F00936;
 Thu, 17 Dec 2026 09:25:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797499527;
 bh=l4eZJeB8kDSFhWY3J1gYknklgco7dFXwXBjUl6a7pI4=;
 h=From:To:Cc:Subject:Date;
 b=jTqdT8oGeBlfK7LYDh1LZEGa5GCmeGiUyRh12CV2hAKCdz96ZuaVurj0+NRs3suG5
 WhqpMjBpZcqcwzshdG7XDAk/2iGKWKxUZ0b/J4KIcXo2wEZJ/rqLSelsKxgGIhCsC5
 ZWYeU7+/qUwpq0opHYp/ZIGWTU9/b0ZV3kTANWtMOXHkawsQl3V0pJGvF5zGCU+2AG
 LrOpPkTd7/qO3f09z2Oo05glDYfJb3CC9ilUIdQQ94YISlgnS0zHvjs9QmpkALKI1b
 MKqFMOfMfwjyvBnlg9xw1naXYHAohzmoGhriItpDO94PTpiaq/BzveWJ1BuaeHqMhV
 NgmSf4MZp9erA==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, Svyatoslav Ryhel
 <clamor95@gmail.com>, Romain Gantois <romain.gantois@bootlin.com>
Subject: [GIT PULL] Please pull u-boot-dfu-next-20261216 into next
Date: Thu, 17 Dec 2026 10:25:25 +0100
Message-ID: <xhkdbbj6kmf7e.fsf@mkorpers-koolstof.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-22.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

Please find the following PR for next:

Fastboot:
* Add board_fastboot_flash/erase/get_part_info hooks

Usb Gadget:
* Add Renesas RZ/N1 USBF gadget controller

CI:
* https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu/-/pipelines/2497

I'll be out from 18/12/2026 until 03/01/2027 for the holiday break.

Thanks,
Mattijs

The following changes since commit 1ee9117fd7025b47e53dbed378e7d583bc5710e8:

  Merge patch series "tqma6: add uuu config" (2026-12-10 10:58:20 -0600)

are available in the Git repository at:

  https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu.git tags/u-boot-dfu-next-20261216

for you to fetch changes up to 87dd16d346814af1fb799e9c6e5f1b73d59345db:

  usb: gadget: Add Renesas RZ/N1 USBF controller support (2026-12-11 13:01:26 +0100)

----------------------------------------------------------------
u-boot-dfu-next-20261216

Fastboot:
* Add board_fastboot_flash/erase/get_part_info hooks

Usb Gadget:
* Add Renesas RZ/N1 USBF gadget controller

----------------------------------------------------------------
Herve Codina (1):
      usb: gadget: Add Renesas RZ/N1 USBF controller support

Ion Agorria (1):
      fastboot: Add board_fastboot_flash/erase/get_part_info hooks

Romain Gantois (1):
      linux/list.h: Add list_is_first()

 MAINTAINERS                       |    5 +
 doc/android/fastboot.rst          |   28 +
 drivers/fastboot/fb_command.c     |   74 +
 drivers/fastboot/fb_getvar.c      |   29 +
 drivers/usb/gadget/Kconfig        |   10 +
 drivers/usb/gadget/Makefile       |    1 +
 drivers/usb/gadget/renesas_usbf.c | 3162 +++++++++++++++++++++++++++++++++++++
 include/linux/list.h              |   10 +
 8 files changed, 3319 insertions(+)
 create mode 100644 drivers/usb/gadget/renesas_usbf.c

