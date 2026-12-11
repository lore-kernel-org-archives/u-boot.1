Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F287606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 13:37:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=f/eDxqKk;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=KSR9ZIrF
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D1D6240B46;
	Fri, 11 Dec 2026 13:37:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RvxOy7HNqsMz; Fri, 11 Dec 2026 13:37:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 764B040B26
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796996266;
	b=qmOg+skGrv6B8Xl2SfqpccfF430DUfUTi3QjO2ilSD9Gp5mN5WDIcB7dgKRbhwmEuDFV
	 AD63yS73dMJY0yquUfxsV0OVXWUSvndhlD2LYaCBoOU8Gc7NLeAW6nmgq8zjoRU873eJV
	 uUDkn/hiiks/4rteR92rESHTV0FvdSeNB+37xD1EmlmoZk9fXJUZOV2CKSZsh7D4kdWQH
	 +SV1N30xaBNnmRdp0nzFYOx99bdgoitjxOXew2+ZHcaB80QOnTf5w0RaffwpTdg0gU0BF
	 ITX0PIGzdCzWp80b6muDJSu/4ZT9n28B2KmVRkOY6VKpdjdECgW7UEmT+24cEFv5Fqg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796996266;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=uqTcXCLWFh1Qwh3XcEyaBuO641y4qphNdY5fP5orO9Y=;
	b=WloaVu9iwR2iDKcX20pxjlrpcQS12bGJRXkz8IUCMpnLaehm86thh2rugSxFGpgNaSun
	 HDsyLsp6Eto2ccFU2ohtCMcI41eWAJ+V94HmC7yaJ1VioJGxDObciB8pDHse/BgW91vzH
	 DyUKLTfaerp8h0q+K28x1uw8sO77xiNOSTflTy/RDgA04Z2XrfBJUIB4C0YoaPWobjzuA
	 DJMh7T3zt9Q/aPkyu6kJ7ntMK2XKaOwFHhZ/tlVBKV/ID1aQG7BGS0yvhegFHDcBQYb3R
	 MrtyLrEL9Do7ykN+y4f/VOBX69FRogyfPA/x7g9AhwmJefRH1OVg8UxGIRpIdOvgBig==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796996266;
	bh=uqTcXCLWFh1Qwh3XcEyaBuO641y4qphNdY5fP5orO9Y=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=f/eDxqKkauFsB4eXocDzia8yaqeI0JnJ/DYMayCR95AvizCbZIlhhEihZitLfaoRY
	 AryYX+iYZdLY1CGCfh/ZZelZA7E12WVx/4INlUlz+XHk133830v1ecNtjvTJJd8kWi
	 s3r2Sqbl+wHpc6j6KbfJeeMeXh7hdImQKWO2XDRqGte5JT1fhJnAfn3Pk5/uCdrm7q
	 kziIfrSMdsB6hmoaMiLj3UBMHnxAqhBL9zsgJ55CX9WqrTaiXhp5Z/gBiqjvCyJl9X
	 +Cib6cciPN3Xu344lZWkpozrgDt+Zu6fuu6NfMRMntDgTnpe/IqGICwj3pUE6Zh1yi
	 YknAumJedS2SA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 764B040B26;
	Fri, 11 Dec 2026 13:37:46 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5406A111
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:37:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 39F8F80E51
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:37:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k5SGXzVRbkBr for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 13:37:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 04DED80AC6
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com;
 envelope-from=robert.marko@sartura.hr; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256
 header.s=sartura header.b=KSR9ZIrF
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com
 [IPv6:2a00:1450:4864:20::336])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 04DED80AC6
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:37:43 +0000 (UTC)
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bc1bb3e785so4500325e9.1
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 05:37:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sartura.hr; s=sartura; t=1796996261; x=1797601061;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=uqTcXCLWFh1Qwh3XcEyaBuO641y4qphNdY5fP5orO9Y=;
 b=KSR9ZIrFgj+hQrF8Gxy5PEOXEl/bb4sDn4koLnSFhk5/gI8UuC8c9OtpkZ7312eEqM
 H5adazOIQs7G51w0+au6IRzxmt3ECvMThFT78XMspFm2GsnLb2GXjurhYu6g6+gmBmEl
 H/+Zc7/4Rjf0vwBvUwHPsx2Gi8fpTb/kTHb6VDH9RjIKwCx6DBUNYxRT9Jr6U26mnwln
 XQRCaE88M7Miq97fMOFUjRZi8hGscvF3QuUPCSjUjGY41ELV8D2zJPOk1aQpBOE3PRtB
 KpOZBmGAKZMWniSoNctuuuSpa/3b+okQp5GC+QFw/EhAZJvCYVZMO1tdfrkg+12zhsFV
 aWXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796996261; x=1797601061;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uqTcXCLWFh1Qwh3XcEyaBuO641y4qphNdY5fP5orO9Y=;
 b=I6+q3zX94nbnoaYubSmGC3qSMtAkgnMhfJwVrrHmo+1VNl9DQVwNG8OkB4QPZm3tdz
 S0QjF8j+kOWRQwuGAtWYDrtYIoezC2CxVV2nBosApI424GWMUxMRZJGdhPd0FkNJBccq
 FuzIRvbXch7TZAEx3N5p2DUQZV0dLL8BeJJNkncjpnHHK8QuerBkA3S5VOv+o2f0nYfF
 LKG7ToCA4+2m0CW0Xxbh+ojIPOidW/URfFZt28WyycwVxtBcVPLM2PgPOibpzqXTV7TB
 3Bvn7XSoOW0UU+cROw6gitX8H0y6hViRFOyprqkE9sDPm5mODZsXhw3ArQNhKbpYbYak
 xDqQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF1je2YaaPXpgjoUn0dhggEBqdBAPCh6+wWtk50Jbmn/1+GgSYgrPzE3dpYAEWQ5KB7hYdzyAE=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8xgQHxMlna5zXqQB5iTcWAchJ1mqnonDYbFEv+BupT45Y5S8PF
 nV5IKnnCDv3Mhilb8xt2dALD0qabsbZYbMJORZJC0ofd3SFWxFiZTTpVvPBcHaJGGuY=
X-Gm-Gg: AZFdTZcexq0ciAbNsK+D21YbXGPdg426p65ffZceANgsZGpS+OO3xABqRphGlNwu3/J
 q2TpJqSiBq6asxMkvi3azK5iC3DCPnWF8eu68O53cl0RZ4Uwp/YjpmI/IHh3qjmZe1+cx5cvTk7
 q20ZimLCEhJroWgA5zYkPBxWZWfZsq/sutQpLwa1KO59d3fDsl5fPGLcxDYuY3Lpcczy2tSjq5p
 79SeRE561cdNbdTR1cA6mGrXTxQDrAfVsL9yGMKQvX7Ys4LtL6EA5SbzDMsqzroHbNTgAFk4J2f
 /EUYdL9nHng38EAG/mPC7hYr5vVbMqmW709mvHmWYY5uubiVncnrjH5XvwLKDJgm463xNvNB1Ue
 cBkLnbwzXsJoEia1yygl7XOOYL9XB27yG8uzx72Z2aQK9Ue5B3cXVzjE05iHUAt/YCeUEz6hCva
 CccLIxbsio5bngchgw2WyIDlm7GzmEa4IJGtKBNx+EvVQVGEIgCY3Q8TNZXysJnas+93L5kwVSO
 6ZSW9j7uBgqWpbDXlZgcbjx8axWAf7c7sz8PL3M7T7K4HGFV8EYtnLdXlMYOswjYJzPVlAZD/Bu
 5Syne8XR393HfO5zq3OgZSxp57qe7TzLKh3Q9YKa4wkxL1b6jIX7CVjfXVkMzX5yI9OoVkjly01
 N3yts2cvqpRsN6kI1dqt3Jzkp3Z81GFnH0gAsEmsUTa6buqu0WQ6cvWORsUso5TAV1xeRmWFc7I
 5d6d+59lN9Zljr3NHycUAvbv4=
X-Received: by 2002:a05:600c:468a:b0:4bc:8f7:5e4c with SMTP id
 5b1f17b1804b1-4bc27a0fa13mr45796735e9.16.1796996261313; 
 Fri, 11 Dec 2026 05:37:41 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-143.globalnet.hr.
 [213.149.37.143]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a469c03sm80647865e9.5.2026.12.11.05.37.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 05:37:40 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: trini@konsulko.com, lukma@nabladev.com, hs@nabladev.com,
 ehristev@kernel.org, peng.fan@nxp.com, jh80.chung@samsung.com,
 tanmay.kathpalia@altera.com, jerome.forissier@arm.com,
 marek.vasut+usb@mailbox.org, u-boot@lists.u-boot-project.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v2 00/15] Add Microchip LAN969x support
Date: Fri, 11 Dec 2026 14:36:18 +0100
Message-ID: <20261211133730.975206-1-robert.marko@sartura.hr>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds U-Boot support for the Microchip LAN969x switch SoCs
and the EV23X71A reference board. The board boots U-Boot as BL33 under
TF-A and uses the upstream device tree with U-Boot-specific additions.

Changes in v2:
- Rebase onto U-Boot v2027.01-rc4.
- Define ARCH_MICROCHIPSW before the driver patches that reference it.
  Make it selectable when the LAN969x target is added.
- Use the common field_get() helper in pinctrl and follow the current
  SPI_MEM selection in the Atmel QSPI driver.
- Add the LAN969x serial GPIO driver.
- Drop the LAN8841 PHY patch because upstream supports it via PHY_SMSC.
- Use the upstream EV23X71A device tree and keep the SDMMC nodes that
  are missing upstream in the U-Boot SoC include.
- Enable lwIP, SGPIO and I2C mux support in the EV23X71A defconfig.

v1: https://patchwork.ozlabs.org/project/uboot/list/?series=497572&state=*

Robert Marko (15):
  arm: define ARCH_MICROCHIPSW
  serial: atmel-usart: allow selecting from ARCH_MICROCHIPSW
  pinctrl: add Microchip LAN969x driver
  clk: add Microchip LAN966x and LAN969x support
  mmc: atmel: remove duplicate depends on ARCH_AT91
  mmc: atmel-sdhci: set GCK rate based on compatible
  mmc: atmel-sdhci: include arch specific clk.h only for AT91
  mmc: atmel-sdhci: add support for LAN969x
  i2c: at91-i2c: include arch specific clk.h only for AT91
  i2c: i2c-at91: allow selecting from ARCH_MICROCHIPSW
  usb: dwc3-generic: add support for Microchip LAN969x
  spi: atmel-quadspi: add Microchip LAN969x support
  gpio: Add Microchip LAN969x SGPIO support
  net: add Microchip SparX-5 and LAN969x support
  arch: arm: add Microchip LAN969x support

 arch/arm/Kconfig                              |   10 +
 arch/arm/Makefile                             |    1 +
 arch/arm/dts/lan9696-ev23x71a-u-boot.dtsi     |   44 +
 arch/arm/dts/lan969x-u-boot.dtsi              |   98 +
 arch/arm/mach-microchipsw/Kconfig             |   32 +
 arch/arm/mach-microchipsw/Makefile            |    3 +
 arch/arm/mach-microchipsw/include/mach/soc.h  |   29 +
 arch/arm/mach-microchipsw/lan969x/Makefile    |    3 +
 arch/arm/mach-microchipsw/lan969x/soc.c       |  136 +
 board/microchip/lan969x/Makefile              |    3 +
 board/microchip/lan969x/lan969x.c             |  115 +
 configs/microchip_ev23x71a_defconfig          |   83 +
 drivers/clk/Makefile                          |    2 +-
 drivers/clk/microchip/Kconfig                 |    7 +
 drivers/clk/microchip/Makefile                |    3 +-
 drivers/clk/microchip/clk-lan966x.c           |  198 ++
 drivers/gpio/Kconfig                          |    8 +
 drivers/gpio/Makefile                         |    1 +
 drivers/gpio/microchip_sgpio.c                |  265 ++
 drivers/i2c/Kconfig                           |    3 +-
 drivers/i2c/at91_i2c.c                        |    2 +
 drivers/mmc/Kconfig                           |    3 +-
 drivers/mmc/atmel_sdhci.c                     |   13 +-
 drivers/net/mscc_eswitch/Kconfig              |    7 +
 drivers/net/mscc_eswitch/Makefile             |    1 +
 drivers/net/mscc_eswitch/sparx5_reg_offset.c  |  353 ++
 drivers/net/mscc_eswitch/sparx5_reg_offset.h  |  201 ++
 drivers/net/mscc_eswitch/sparx5_regs.h        |  701 ++++
 drivers/net/mscc_eswitch/sparx5_serdes.c      | 2703 +++++++++++++++
 drivers/net/mscc_eswitch/sparx5_serdes.h      |   69 +
 drivers/net/mscc_eswitch/sparx5_serdes_priv.h |  130 +
 drivers/net/mscc_eswitch/sparx5_serdes_regs.h | 3047 +++++++++++++++++
 drivers/net/mscc_eswitch/sparx5_switch.c      | 1181 +++++++
 drivers/net/mscc_eswitch/sparx5_switch.h      |   69 +
 drivers/pinctrl/Kconfig                       |    8 +
 drivers/pinctrl/Makefile                      |    1 +
 drivers/pinctrl/pinctrl-lan969x.c             |  579 ++++
 drivers/serial/Kconfig                        |    2 +-
 drivers/spi/Kconfig                           |    2 +-
 drivers/spi/atmel-quadspi.c                   |   11 +
 drivers/usb/dwc3/dwc3-generic.c               |    1 +
 include/configs/lan969x.h                     |   36 +
 include/dt-bindings/mscc/sparx5_data.h        |   19 +
 43 files changed, 10172 insertions(+), 11 deletions(-)
 create mode 100644 arch/arm/dts/lan9696-ev23x71a-u-boot.dtsi
 create mode 100644 arch/arm/dts/lan969x-u-boot.dtsi
 create mode 100644 arch/arm/mach-microchipsw/Kconfig
 create mode 100644 arch/arm/mach-microchipsw/Makefile
 create mode 100644 arch/arm/mach-microchipsw/include/mach/soc.h
 create mode 100644 arch/arm/mach-microchipsw/lan969x/Makefile
 create mode 100644 arch/arm/mach-microchipsw/lan969x/soc.c
 create mode 100644 board/microchip/lan969x/Makefile
 create mode 100644 board/microchip/lan969x/lan969x.c
 create mode 100644 configs/microchip_ev23x71a_defconfig
 create mode 100644 drivers/clk/microchip/clk-lan966x.c
 create mode 100644 drivers/gpio/microchip_sgpio.c
 create mode 100644 drivers/net/mscc_eswitch/sparx5_reg_offset.c
 create mode 100644 drivers/net/mscc_eswitch/sparx5_reg_offset.h
 create mode 100644 drivers/net/mscc_eswitch/sparx5_regs.h
 create mode 100644 drivers/net/mscc_eswitch/sparx5_serdes.c
 create mode 100644 drivers/net/mscc_eswitch/sparx5_serdes.h
 create mode 100644 drivers/net/mscc_eswitch/sparx5_serdes_priv.h
 create mode 100644 drivers/net/mscc_eswitch/sparx5_serdes_regs.h
 create mode 100644 drivers/net/mscc_eswitch/sparx5_switch.c
 create mode 100644 drivers/net/mscc_eswitch/sparx5_switch.h
 create mode 100644 drivers/pinctrl/pinctrl-lan969x.c
 create mode 100644 include/configs/lan969x.h
 create mode 100644 include/dt-bindings/mscc/sparx5_data.h


base-commit: ddb50d58ee013903c11cb9a8f066cfe0b845b842
-- 
2.56.1

