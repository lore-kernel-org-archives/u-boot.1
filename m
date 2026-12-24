Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BBE7606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 12:10:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=a1ggJqZS;
	dkim=pass (2048-bit key, unprotected) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=c1s/YZR6
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id F2758811C5;
	Thu, 24 Dec 2026 12:10:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a_ZJ62MamFa8; Thu, 24 Dec 2026 12:10:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B32D181153
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798114215;
	b=NDG3YXuRAx1cM+vphVGzdg9IbtvPD4ebI+3IrR70Qjx6nsDoSgzBSR/SOF+qVdCvToa6
	 +HaKMyJuORMl+7PJjseDo/8XdNZLu2j4ZK4W5B/eslMFRyWgd/QfiF15X1MxiWdL4eXA3
	 WEZ9jAbgbBnrhzykL6t7Bzry5HTFvayLURoafd8AFF9Axyn99xJntIqK5hFiO5r4YpKOM
	 QxabdR4GhowW09z4CbkffnTVweQjyfr+hUq9Ro108D4jVQ4JI9nZ3DZpSoqYYAubvVhXf
	 AJrbxwPNx9j9A7uhm87KQK1f8vIjveRWq8furX8PAOwvJ/B4UV0Gh9jqBhN15C2kw1w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798114215;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=RSUMqAiv8Vs2ZQhDB3Soei5/AxRV25ztFVnz2Bs7CI8=;
	b=SLuKqT6pICuzHtdhTeThcTmpmxEgVL4W23omBEMUO9qSmG2FOgJ5XGBves2FwGnF7Eko
	 vTSKmNYeNseZKSxCUZLVnij2ac+Td8BJpFS02vTrM5O0twCN5WqkCiB/jid0U58hGN5S5
	 fnsGBK+N/T5do9Hss7NnImzxK0IwQFoTIXDFmS735XOkSiXLUOYz1XuvPs+tjhs9Ntfwc
	 6odm4XiPoV45H+lYWRS/HpcqnN6K9aOThkT35ZCe3I5ZlTbpmh4i5u/+hIFl/SrKsYXff
	 gLo5c5adpDF23OWY+7TTPCp05/x3J0TI3U8+iA//SFCPQlmC8BESgsqAjDmdpaLZeeA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798114215;
	bh=RSUMqAiv8Vs2ZQhDB3Soei5/AxRV25ztFVnz2Bs7CI8=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=a1ggJqZSShbaoUUDN8a8oo9bM434vMNH/VecG67u1vALesE6RV8vlmVXf2m066K2L
	 DwYr41yD4z5w1eq5EugE43UwsRTZ3cAeRygi9L3MBtMR4QygA+Zuchyi9/OhtOfIFl
	 83ha0P1L+rFjj/6/LP2QFz/K2Vr5SiJSFzQrUmzR6FNfWe9FRk5LwXshR54hdTPF2z
	 4Mfnx99rQqxnou4VItGbkPL14/mztv7xNG2jJSMAciopSKHDG7Em4xCphqoN30NA8Q
	 iEykAunOLzBxrGqxJejAmF8eWgqJy6GzLLN1HVy3Sn0XxcTbVYrUzd+wZiPJGPn5yr
	 UFZWczwJhCJIQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B32D181153;
	Thu, 24 Dec 2026 12:10:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5C5BD330
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4E38B4042B
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6AnA-nqTAjHQ for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 12:10:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org BB971405C5
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com;
 envelope-from=robert.marko@sartura.hr; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256
 header.s=sartura header.b=c1s/YZR6
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BB971405C5
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:12 +0000 (UTC)
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4eff2ca98bdso1625372f8f.2
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 04:10:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sartura.hr; s=sartura; t=1798114210; x=1798719010;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=RSUMqAiv8Vs2ZQhDB3Soei5/AxRV25ztFVnz2Bs7CI8=;
 b=c1s/YZR6q3mU/v1/EjYW0tLkKbYv7qKskarBTTUUWxs9ebh7AqkvJD5vZcYX0ofxRR
 XxyG2/ose6xdidmFxJiGpQQHE6VXn9t41C3+iIAt/y49sM2OctbD8n0SabagcgziQhs2
 YG0wObxVz8UhPKlnybmnZwIy+dEVy6foi+cbX9BJzNpb9q2T3JXmyBgOkA7piX1N3QxJ
 VClj026fJdDcs3X4w5/ItQTTEGoJBh7Z8PZiznSaBjqNbDxG3XGmdGfVMfL37a/Qpy38
 3ck9Db7G8KHOQEMSWaMUA6MdorVIx7l3CrsRM+1+Fh6Iv23yZnv4rwkT4msYG5wW/Fyt
 tS8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798114210; x=1798719010;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RSUMqAiv8Vs2ZQhDB3Soei5/AxRV25ztFVnz2Bs7CI8=;
 b=hvs9wykQrxobb5V0RS9Tccs6fgS5OfGIoL1F5cLYN62kPS0BsoPZAg/99VUxlYpM/x
 hc+shaAgKA7xn0mP58StiYvWUrGBuqjjHcGkrEVZtglNrp7v96i7rgU23ImRfoKV0sI3
 uNOfMcvgRi0D2FtVIK4WQZMFBaWDZ3/94b7OuPGu28FZltB13ATabVbEGbVqW+7ZPTDt
 u0I4HAp4/7ofL6PnEmBb0o/oaQyD3aEFsgbt0TTecDjWdUNeB7KvF+Rt8W45koJnz8mB
 M1YsN03NYiU2ONFEh38sIzCFpdT8TlPelVpXV4+qvYnt3ToIoAiUFUkzlJSyahM8p/eP
 8OrQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFrDq7q1BdeTPXy7ISHu+Ee11tkTXC1XNriwTgIEBkZb9GB6UeG3akZKw5Q4UvlKfWgXB/F1k8=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGYEGv5djMUkAZCI7YjGVb5Xu2M6cUm50q+kTG31ACTyTkWzt2n
 6gJNTUJaM8tB8ANFncSgv73MmftCqD/WW6Ei64IA9CGAmSHm/6hNCSp/IcuHihykL7w/4D2cEXb
 xY5KT0Xs=
X-Gm-Gg: AZFdTZfF36k3YufXWDkg52qeiItOMHXvs76f0l7JLbG5QMYILmB2QgUOFxmI9os5F37
 3UZQX4Gcy6HyInT/eB6Tf/8ogNuM9X0v2xmv5RyXqHl4+P03VLtd5KIrYJF4ozI//N1aQI5yg+y
 ZtYgz+PGOnsABuZs89t0bUis8fzPzaT7SDU1yraYDCXA9idvrMhp//ErfB1mpI6kcGuee+aUlNc
 f6kUOiNYMUTdwC1LYG3p4I9eDx6auF4x7mIuNe4/zUWMctjGf6tkRXvsgDRzauuNbTUTWJhmnTF
 2CWOy6XjLOwwKl2BLpCPsB4JJecDwVOA5GNA8GB0jhwa9l0i+0wkQOiXO7qUlvAH9bdf9LDIhl2
 SRK1xzbitPUYTm8CRHhJGyXRb6ZD3vrSQjePejd3cIu6pMjYwZY9v4O4k6wGdacHXf9PiuTJRax
 63xzQ8NzQ0swSQ1RYMTZTRu+o0q0kM38iGQd24ZMDVDUcPFqbEH+ROzBBY08ncwf0Fsa/cNN7r7
 f0DNDUFxV5wOkaUh2kNd8OTAPUwkpZXqNx4hfeFqWLJVcXQtxJ72RkdlSjUoSFHgh8GlN6m1mhB
 k8AAGEpbh+QLaGhSy+uE2kgjZb26JvF/SM0F7yFBWPRfzCtFgGapdzUVQs7UvBP1Kj8xbNKyyOT
 7cgm36sUeIamIhcvEVXhR3hNWt5kURvxVjPEXJV+UeiJr4fKAMc5W5kbE6xRakRSnDtSnhtbOse
 /LbxteLD6gut7JT68kmyLqPa93JHQ+qIunA3rSXAzl9yuGoecSbUZk9AgEyBmD
X-Received: by 2002:a05:6000:25ca:b0:4f1:5493:5cdd with SMTP id
 ffacd0b85a97d-4f154936057mr472897f8f.37.1798114210630; 
 Thu, 24 Dec 2026 04:10:10 -0800 (PST)
Received: from threadripper-fedora-workstation
 (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0e76c8086sm15058818f8f.55.2026.12.24.04.10.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 04:10:10 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: trini@konsulko.com, ilias.apalodimas@linaro.org, lukma@nabladev.com,
 hs@nabladev.com, peng.fan@nxp.com, jh80.chung@samsung.com,
 tanmay.kathpalia@altera.com, ehristev@kernel.org,
 marek.vasut+usb@mailbox.org, u-boot@lists.u-boot-project.org,
 claudiu.beznea@tuxon.dev
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v3 00/13] Add Microchip LAN969x support
Date: Thu, 24 Dec 2026 13:08:23 +0100
Message-ID: <20261224121002.254921-1-robert.marko@sartura.hr>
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
and the EV23X71A reference board. U-Boot runs as BL33 under TF-A and
uses the upstream device tree with local additions for eMMC and QSPI.
The SparX-5/LAN969x Ethernet driver and EV23X71A network enablement
are deferred to a separate series.

---

Changes in v3:
- Rebase onto U-Boot v2027.01-rc5.
- Capitalize ARM in the architecture subjects and drop the temporary
  `depends on n` from the ARCH_MICROCHIPSW definition.
- Remove redundant PINCONF guards from the LAN969x pinctrl driver.
- Add a clock dump callback to show generated clock rates and enable
  state on LAN966x and LAN969x.
- Use the device tree's assigned clock rates on LAN969x SDHCI while
  retaining the 240 MHz GCK override for existing AT91 controllers.
- Drop the conditional clock header patches for SDHCI and I2C. Supply
  a common empty mach/clk.h in the LAN969x architecture patch.
- Split EV23X71A board code, device tree includes and defconfig out of
  the LAN969x architecture patch into a dedicated board patch.
- Move the switch driver and EV23X71A networking out of this series.
- Clean up driver, architecture and board style. Keep the Atmel QSPI
  clock header include unconditional.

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

v2: https://lore.kernel.org/u-boot/20261211133730.975206-1-robert.marko@sartura.hr/
v1: https://patchwork.ozlabs.org/project/uboot/list/?series=497572&state=*

Robert Marko (13):
  ARM: define ARCH_MICROCHIPSW
  serial: atmel-usart: allow selecting from ARCH_MICROCHIPSW
  pinctrl: add Microchip LAN969x driver
  clk: add Microchip LAN966x and LAN969x support
  mmc: atmel: remove duplicate depends on ARCH_AT91
  mmc: atmel-sdhci: make the GCK rate override optional
  mmc: atmel-sdhci: add LAN969x support
  i2c: i2c-at91: allow selecting from ARCH_MICROCHIPSW
  usb: dwc3-generic: add support for Microchip LAN969x
  spi: atmel-quadspi: add Microchip LAN969x support
  gpio: Add Microchip LAN969x SGPIO support
  ARM: add Microchip LAN969x support
  ARM: microchipsw: add EV23X71A board support

 arch/arm/Kconfig                             |  11 +
 arch/arm/Makefile                            |   1 +
 arch/arm/dts/lan9696-ev23x71a-u-boot.dtsi    |  28 +
 arch/arm/dts/lan969x-u-boot.dtsi             |  27 +
 arch/arm/mach-microchipsw/Kconfig            |  39 ++
 arch/arm/mach-microchipsw/Makefile           |   3 +
 arch/arm/mach-microchipsw/include/mach/clk.h |   0
 arch/arm/mach-microchipsw/include/mach/soc.h |  28 +
 arch/arm/mach-microchipsw/lan969x/Makefile   |   3 +
 arch/arm/mach-microchipsw/lan969x/soc.c      | 138 +++++
 board/microchip/lan969x/Makefile             |   3 +
 board/microchip/lan969x/lan969x.c            | 114 ++++
 configs/microchip_ev23x71a_defconfig         |  71 +++
 drivers/clk/Makefile                         |   2 +-
 drivers/clk/microchip/Kconfig                |   8 +
 drivers/clk/microchip/Makefile               |   3 +-
 drivers/clk/microchip/clk-lan966x.c          | 245 ++++++++
 drivers/gpio/Kconfig                         |   8 +
 drivers/gpio/Makefile                        |   1 +
 drivers/gpio/microchip_sgpio.c               | 265 +++++++++
 drivers/i2c/Kconfig                          |   3 +-
 drivers/mmc/Kconfig                          |   3 +-
 drivers/mmc/atmel_sdhci.c                    |  11 +-
 drivers/pinctrl/Kconfig                      |   9 +
 drivers/pinctrl/Makefile                     |   1 +
 drivers/pinctrl/pinctrl-lan969x.c            | 580 +++++++++++++++++++
 drivers/serial/Kconfig                       |   2 +-
 drivers/spi/Kconfig                          |   2 +-
 drivers/spi/atmel-quadspi.c                  |   9 +
 drivers/usb/dwc3/dwc3-generic.c              |   1 +
 include/configs/lan969x.h                    |  35 ++
 31 files changed, 1643 insertions(+), 11 deletions(-)
 create mode 100644 arch/arm/dts/lan9696-ev23x71a-u-boot.dtsi
 create mode 100644 arch/arm/dts/lan969x-u-boot.dtsi
 create mode 100644 arch/arm/mach-microchipsw/Kconfig
 create mode 100644 arch/arm/mach-microchipsw/Makefile
 create mode 100644 arch/arm/mach-microchipsw/include/mach/clk.h
 create mode 100644 arch/arm/mach-microchipsw/include/mach/soc.h
 create mode 100644 arch/arm/mach-microchipsw/lan969x/Makefile
 create mode 100644 arch/arm/mach-microchipsw/lan969x/soc.c
 create mode 100644 board/microchip/lan969x/Makefile
 create mode 100644 board/microchip/lan969x/lan969x.c
 create mode 100644 configs/microchip_ev23x71a_defconfig
 create mode 100644 drivers/clk/microchip/clk-lan966x.c
 create mode 100644 drivers/gpio/microchip_sgpio.c
 create mode 100644 drivers/pinctrl/pinctrl-lan969x.c
 create mode 100644 include/configs/lan969x.h

-- 
2.56.1

