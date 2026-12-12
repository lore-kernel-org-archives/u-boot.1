Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B1B8606A31D
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 09:31:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kjemlt4u;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=nsaacvcz
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6D29540BFE;
	Sat, 12 Dec 2026 09:31:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0vCJC6iHLCwE; Sat, 12 Dec 2026 09:31:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4FA2D40BD6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797067872;
	b=r7TZteaqcazBDBStg3mv0zsQ3ko1snmL4ThJy4TzUqSOj7YUpyO5qhQkM7pR8OkTBxRr
	 aq92QhzeR2FomkkyhkWqIaf6EwmsLBD9rlbBHbhMi7D4CB1ulbMb84kKqWRqFcEbp4IAR
	 hvKGdRGI9yRCVlkqrFhh9hp1VwbXGXmUSFRrcNdRdZd6N2i2fYSkbHccE2B1nKcgR/t8/
	 MKeaQyTV4mxgeM8Wu+N0grChcL7Y04t/cMaYDi1yDzQIXUHi0jCVSgGOqpte5g/IUciZF
	 evAkPDcGvdZPdhIsfCAep4UmvbwfrpH33cImeToSnk7vkw3+dHn/Rx/9DNCyrNazX+w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797067872;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Content-Language:To:Cc:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:UI-OutboundReport:
	 X-Virus-Scanned:X-Virus-Status:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=liqxmjZr16eiKn5hAPU01rWoBR8EYEju9yWoTKcahtE=;
	b=P1TOFTv/Ee3tHlEudrVpQjTgrWmHr0oJzGuX1vocL4ZP+iVZ0Cez2bbaKJLFRWs5bo9n
	 ND7XD6LfIc1Xl4y4GUlb0LSDn4n9Km8Yq+K0Pr3/qWmanqBpjRvytk3coJDM5NGEjNmHh
	 5tgb6HsIRZVZHna4/yw/Td9uRSCihq/2GKo3GJLWLxszgsD2qjEzJnq4bhgiYCok7oyg0
	 dW4HT78crdk2wXQdMyZXQ5CVHmnlO1nuEmIFmo52R1wBs13psC2yiNEJYzQb7sk9ZcTze
	 puvjZb9cBe5705/2AdzEyPzh0iPg1JLRh7FtS7/0KXwY7xMYKfJoy8iZFtI1Gl/EhlQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797067872;
	bh=liqxmjZr16eiKn5hAPU01rWoBR8EYEju9yWoTKcahtE=;
	h=Date:To:Cc:From:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=kjemlt4ujxY4gLb6tAQcpK6zumrAO98zTKekTqu7SpJ8afPgcKE2Nv2rdI2FsUlIS
	 /a2UwLl1JBvVnrVnhHNcQb1GQ+huiZxawhMdEJjPw2SoAhYp5NgZLOx4g4JQM9zesr
	 z1EI6BxphTgqKS3xSLonBG93ErJil9PPfpMyMUL1zO++RCfJjSBf02oB1TXp7yoHR+
	 bN1QQAD4LnF+FmkWdqkSvgB8MBuwpTtapeZI34pXBH4DjR5VV8tAnoSdi2u7LYEDQN
	 umu7v04VAYtka6Tl6yyVjP3UTBoHY0zGA1JI/dSTfEyjyUZWH+Cd3fbNLusWK/knzZ
	 blyxTDFUp9XpQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4FA2D40BD6;
	Sat, 12 Dec 2026 09:31:12 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C1504325
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 09:31:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B31F181EB9
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 09:31:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cysMPsfpu5KY for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 09:31:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AA16580E27
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=85.214.62.61
X-Comment: SPF check N/A for local connections - client-ip=85.214.62.61;
 helo=phobos.denx.de; envelope-from=xypron.glpk@gmx.de; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp1.osuosl.org; spf=fail smtp.mailfrom=gmx.de
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256
 header.s=s31663417 header.b=nsaacvcz
Received: from phobos.denx.de (phobos.denx.de [85.214.62.61])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AA16580E27
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 09:31:08 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 5813A83C2B; Sat, 12 Dec 2026 10:31:06 +0100 (CET)
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 0FAF28056B
 for <u-boot@lists.denx.de>; Sat, 12 Dec 2026 10:30:59 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=xypron.glpk@gmx.de
DKIM2-Signature: i=1; m=1; t=1797067858; mf=PHh5cHJvbi5nbHBrQGdteC5kZT4=;
 rt=PHUtYm9vdEBsaXN0cy5kZW54LmRlPg==; d=gmx.de;
 s=s31663417:rsa-sha256:k/XRaRElTxrA3Lam46E1JO+HlJQz
 uU97LNC1JsGnsqQJPXot0ngduz74CxPg/CXar5tfE9BBQQHHIztSSI1/1D5b137/AESa6hU9iWZ
 v5wWmB58Cr2YKbE3zDnM4D76xqDcNuFIQseal0ZvErreYe67li/bI+Y4m9RjF5/dr6ItWFaGXjH
 U3CZMmmCYnMhXUaVdIlywHegc0PMYIgJpk95QAT9elidJt+GKQ17kTYn6Zz2H5J2xzWc+/zcahn
 qbK1WCwvfD0NAgGMbUh3QVNXvQC6WOEuwh+Uw0JXD7Lh8fnFb8/km+SCAPiYjVli4RJHU1NtixP
 Xof5biHsxAPskg==;
Message-Instance: m=1; h=sha256: UPHQ1bFONWKi8zx4McqKmDU8IFmkpGq90rwR5Qfmx0I=:
 kfHr4/6/R5q0e4Hfv4x2zmjdJf+sJyfeIASGbHcYXew=, sha512:
 eS1DePsANTroTDtlPJhwCa/q6U3eiyGyhDhTBLDVcEpRYEJqTGmnWDsbhUI7ZK1HvrzNqnN99hefTetJzUFiUA==:
 IXqVsBEvsDUXK3QsoKnSzQPgofOwLXkAtm9zfFaEWusFSWxhI6HCr4bYZ9J6RC7a1B0mPQI1cUOBlDJzTvETvQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797067858; x=1797672658; i=xypron.glpk@gmx.de;
 bh=liqxmjZr16eiKn5hAPU01rWoBR8EYEju9yWoTKcahtE=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:From:
 Subject:Content-Type:Content-Transfer-Encoding:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=nsaacvcz8zfqtw9/5ttExGKXVAOQuw010TUqWY0BwYMU5U3/dO3ASN5+6bBcLqVJ
 y2tq6j5R01+nGGQFB1tJIlaO/6skkAHzLZLTKQXnzY7I0OZC2WaP2CaW8wul9TW1y
 JgCS913lAZa1S/eKg3n+32zQqGn+dGbDgGprOE837evUeWvF7YI0J7qtiC4SDLImz
 qoTzjB7RJyAMEr4mTJ8gbBCkFxvNr3kf4sybjsnO7uLyQTk/3sQfN80/K/eCwW+xy
 nZ2p1cXHQ8AlamAGY03vSH3QMKoQ1YoTvJW/PvimsEsp05Mma+jCTkzK0Fk0Gr1gq
 8ZmfcmgFjEr/8/3TTw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MFKKh-1xeGSJ2Dw9-00FibZ; Sat, 12
 Dec 2026 10:30:58 +0100
Message-ID: <35cab7d4-0851-40a2-afd8-af806173d6d4@gmx.de>
Date: Sat, 12 Dec 2026 10:30:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: Tom Rini <trini@konsulko.com>
Cc: U-Boot Mailing List <u-boot@lists.denx.de>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Dmitrii Merkurev <dimorinny@google.com>,
 Felix Moessbauer <felix.moessbauer@siemens.com>
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
Subject: Pull request efi-next-20261212
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:HCBL4+j5LadA86HcONV+NOETkNB0QRH+4a0epJV4FoZiWoYS7v2
 tmTGLv/bvI7nvCEd75tOBsH4QeW70WzppsrYeVj1DxNhyXMHNSShjVnvBTPYmndxcbHuEdL
 L4ncGTT4Zu03PrEj/WbQDYELNYU+npqm5WkLwEuqJU/1s1CssDXnY++eWeDaPiZdVbqbWn5
 wv9A7YAzmD/Mjyz+Cw9lQ==
UI-OutboundReport: notjunk:1;M01:P0:UTuSPU4vSKQ=;q/OJ0/Cojs5HEsBUf7SDnil+eYV
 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
 SG0lWC+sFf9I=
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_FAIL,
	SPF_HELO_NONE,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dear Tom,

The following changes since commit 1ee9117fd7025b47e53dbed378e7d583bc5710e=
8:

   Merge patch series "tqma6: add uuu config" (2026-12-10 10:58:20 -0600)

are available in the Git repository at:

   https://git.u-boot-project.org/u-boot/custodians/u-boot-efi.git=20
tags/efi-next-20261212

for you to fetch changes up to d0935e5824803910589cc931c3b689cdd2dda18f:

   efi: gbl: Add Android GBL EFI protocol definitions (2026-12-12=20
02:26:12 +0100)

Gitlab CI showed no issues:
https://git.u-boot-project.org/u-boot/custodians/u-boot-efi/-/pipelines/24=
13

=2D---------------------------------------------------------------
Pull request efi-next-20261212

* add defintions for Android GBL EFI protocol
* implement the EFI_TIMESTAMP_PROTOCOL

=2D---------------------------------------------------------------
Dmitrii Merkurev (1):
       efi: gbl: Add Android GBL EFI protocol definitions

Felix Moessbauer (5):
       timer: provide the counter end value
       timer: set end value for drivers with narrow counters
       efi_loader: implement EFI_TIMESTAMP_PROTOCOL
       efi_selftest: add test for EFI_TIMESTAMP_PROTOCOL
       doc: uefi: describe EFI_TIMESTAMP_PROTOCOL

  MAINTAINERS                               |   6 ++
  doc/develop/uefi/uefi.rst                 |  15 +++
  drivers/timer/ast_timer.c                 |   1 +
  drivers/timer/cadence-ttc.c               |   7 ++
  drivers/timer/sp804_timer.c               |   1 +
  drivers/timer/starfive-timer.c            |   1 +
  drivers/timer/stm32_timer.c               |   3 +
  drivers/timer/timer-uclass.c              |  15 ++-
  include/efi_api.h                         |   4 +
  include/efi_gbl/avb.h                     | 172=20
++++++++++++++++++++++++++++++
  include/efi_gbl/avf.h                     |  41 +++++++
  include/efi_gbl/boot_control.h            | 104 ++++++++++++++++++
  include/efi_gbl/boot_memory.h             |  62 +++++++++++
  include/efi_gbl/common.h                  |  57 ++++++++++
  include/efi_gbl/debug.h                   |  44 ++++++++
  include/efi_gbl/fastboot.h                |  88 +++++++++++++++
  include/efi_gbl/fastboot_transport.h      |  56 ++++++++++
  include/efi_gbl/os_configuration.h        | 103 ++++++++++++++++++
  include/efi_loader.h                      |   4 +
  include/efi_timestamp.h                   |  35 ++++++
  include/time.h                            |   7 ++
  include/timer.h                           |  10 ++
  lib/efi_loader/Kconfig                    |   9 ++
  lib/efi_loader/Makefile                   |   1 +
  lib/efi_loader/efi_setup.c                |   7 ++
  lib/efi_loader/efi_timestamp.c            |  77 +++++++++++++
  lib/efi_selftest/Makefile                 |   1 +
  lib/efi_selftest/efi_selftest_timestamp.c | 142 ++++++++++++++++++++++++
  lib/time.c                                |  13 +++
  lib/uuid.c                                |   4 +
  30 files changed, 1088 insertions(+), 2 deletions(-)
  create mode 100644 include/efi_gbl/avb.h
  create mode 100644 include/efi_gbl/avf.h
  create mode 100644 include/efi_gbl/boot_control.h
  create mode 100644 include/efi_gbl/boot_memory.h
  create mode 100644 include/efi_gbl/common.h
  create mode 100644 include/efi_gbl/debug.h
  create mode 100644 include/efi_gbl/fastboot.h
  create mode 100644 include/efi_gbl/fastboot_transport.h
  create mode 100644 include/efi_gbl/os_configuration.h
  create mode 100644 include/efi_timestamp.h
  create mode 100644 lib/efi_loader/efi_timestamp.c
  create mode 100644 lib/efi_selftest/efi_selftest_timestamp.c
