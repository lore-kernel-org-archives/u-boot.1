Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E8A606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 22:36:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=J8UhNOKf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bn7QYcft
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B592E40BC4;
	Thu, 10 Dec 2026 22:36:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GjD3sQMfyBPI; Thu, 10 Dec 2026 22:36:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DADEB40B7B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942210;
	b=l7z4cMt+eXxK2zhaxMYvbS9eTxs1K1yYlj2nLuDhXJdCtmFjpBDl/L0kWbdC6Jqr6Jk1
	 syfrzIRzzdFWt6BSDUOGSpEZ4EX1BH/pp3aOz81d/uY5OzNtDpgh74YPPstmgUlC/fKGn
	 MfxWqR5PhcVgC27h4Dk9QF/w8NmixpafXGzJE2HG/M67M05Da91nizKtHoDD3sONbbuhk
	 c6U9yEYkBKqYzqwE2cXU16ZGuk4alMfYqnf38gTWZmbsOT0f9V4kcTZh6o3bF+f2yE0WA
	 /pZ0wW0tX4V/sdp9AHXhF4JwXL74UyI3jk+NEgoS0Uk2XzKmHeG8Z3FPV/SZTue2uAg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942210;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=2LXzUG5u9ptPhIPqKD6ZkH+NRBtoCvUyZuJ2dMF9wKM=;
	b=a6zE3DJ4Q9pswEWZyep7nWlaTDO9U43ePMsH/gymG04MSGdU4IKsP17S+ZTMC+/NiHmH
	 0zUg/mReS2QY2/im6MDgvwmErmcWSNjsSIC+vDeVRP197G1Cb1X5ohnHZWpH9OxLoIAwO
	 cSsjS1us8+DTZiUlYXDeUWKtpBEjxdvqhoIalN/K7bzXBnhtwJUcC4EV0410bCHq15BeO
	 pwQM2gay9q9HySyXd1llE8pW0Kg5LsUzMknillAH6s70263Uj9VmFzeL6xBuyq/jEhejr
	 WV66LjUykEWDnuvzDrF9H40DVomUyfyJUzKjyU9CMKU1aAhKuU9+c4nSklNS9nrHsiA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bn7QYcft;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796942210;
	bh=2LXzUG5u9ptPhIPqKD6ZkH+NRBtoCvUyZuJ2dMF9wKM=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=J8UhNOKfJKAHQsd0MD0lXQK7zE+9ls3Jf7IpuS2R3KbO0zhhkeQ5CVRGJ0Jf0TzuC
	 0qfaf135hGCCpPUb6OV4EcCqT8ogvj2Iv0HJ79ewik0TydgUHhYSBLz9hzLlT+tbfi
	 7ec8S8XDEB17nUpIGBEU0mEh/oleDCcPzf4u9wtHb5xxFrzCHCgC8BGxzXvqlbo8gm
	 edoNDrFmUXJnb5czP8mOzlvbIv04iOKd9szPklJrcyDMAR/dG/+s+yFVbDW2nJC9DF
	 a2Gr83Wf5ExKnowPlfVopxBi2iu2pwOntuBcOcBHJRR3mJxijQ/t98KuojKDydu+nS
	 vwWutX1ovjs1w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DADEB40B7B;
	Thu, 10 Dec 2026 22:36:49 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 302FC364
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 22:36:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1BDAD40B7B
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 22:36:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Rxdqy1eiE7FL for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 22:36:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 47A6840B76
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::32"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::32; helo=mail-oa1-x32.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=bn7QYcft
Received: from mail-oa1-x32.google.com (mail-oa1-x32.google.com
 [IPv6:2001:4860:4864:20::32])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 47A6840B76
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 22:36:46 +0000 (UTC)
Received: by mail-oa1-x32.google.com with SMTP id
 586e51a60fabf-4d37b7b345cso57639fac.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:36:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942206; x=1797547006;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=2LXzUG5u9ptPhIPqKD6ZkH+NRBtoCvUyZuJ2dMF9wKM=;
 b=bn7QYcftqGULxDyFA53PO4g9xltPK8TsMsz5SN0hoIZr6l7J6en/jYAWYUvCPfCij/
 K/fU/q+1v0EH8BEvh/Bp9VZ14mWqLzLMTY+o0TyqJGy5NnSJWrcMXd0G29KVlTswIO1s
 CSlp1wSAEPE5hoFMivixcoT2HumXm5xYrQrinSisW0CLzyW9lJQoGikjqdWN7pCTC1C2
 Nmj9Xzd5L6IsvHW+gi5RoTnCevZUuAQMWtti4tpvJ9+qFA+Lhb1OfaZsv6x+VwPpyqc8
 Au667vPxHHkn0+QIasNavlvu2c1hEnZDEA/fzUjtwhavkttZ01rLIVLF+Trd8QRVpSVW
 LfUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942206; x=1797547006;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=2LXzUG5u9ptPhIPqKD6ZkH+NRBtoCvUyZuJ2dMF9wKM=;
 b=apwIoiu6RO0ee/fSGvSg6iX5hdacPQ03tgu/TuYVEWIW+2vY5nNrCTqbKohm6Lf3HJ
 KB6v48Nq+3Yu54m9mKDXc1eCEhtoo1zlZCh6VU2FUTCDS7iHiA7WR0XDlHedaTN/fBfH
 /qeVxfcguNQShIRfGCxE99NpKSsvAh+Yct+HQlIfGFLVGuMoa56cpFVbnih2oczG/7A1
 I+6Qur0GWZQFn6lh/8CXIfDlA9jm6eMWKpP5sSKhOxeCsv33WW5r9AJh67R6bplat4nh
 ut44SeatypvP+zBOg2ZM7vzFbQQuYTlmL0LovKMktNgK2QNrjLsmvj3aRXj5I+wsXsjX
 0kkA==
X-Gm-Message-State: AB4q+uGmz2e/gRkDCxc2HrfMg68XhY/hcby+2ZxUhMZid/tViwprx3Y+
 9b3MVBl2i//inZhUK5REykd81xKb6jkTfcSZKMe5YDl/pU/I+3AaJ4vo
X-Gm-Gg: AZFdTZcWGNjMkRowaCoDiJE7Lt+1R0G+0YKEfcVxfTyFKy5h4hpcEyxy+2qEikmFkSb
 sARU0QS8nFJyyAzN4ONuOH5/9INBbMyco4J3YiT5sxr1haLdj6wVmk/TULhaPvnXiHCNNS20xPX
 bMWSi2uP23G+GxULvbF9BZIe5L5EAtgDyE/yiP3O+GEWzBfx1kicHYzeq32zxEGkuVrwfggF1wr
 QIPveyfATVXjPfKOtmTCFwuSRF56H7+gzizAOvtn2rtVKheyX6rxbieK4RKgkjYrPXXCqsq6A60
 MImNeFpOzRUzrTaT64TZSdSMxycB+1E4kUroMEdPOjAR/X+d4ebwjBs7aZw7955iM2157TD22iw
 qi4DAkqwcdJ3wfm0hdJlkh5Z5UhFtk1vkj2XncqTLVv5ahaq+h8g8UYFmmYTL1tCsj12lzFV7ZJ
 n5IcVy4JGnQv7NED/GEykSvxZzZ3J5jq06AKirNDZ6OywUU5+FXeTDkQuyY8f9VDYbG4O7pivmH
 BSz3Rr14XotOM1eIrhuwpN7GCknYgCgL33dEv3msKDAEQMkPba0aJbFQJwAgLgW964bWy3//puX
 710T6C/u9Kq4tbdNkXchWfDZg+OBaQPy2+hFFI5COhHSCFQjx+T5wHk9aqD2fQu4khzyO66EG+6
 jTc6RpAX+KC2w6TNYQ4qin6Z+qnaLHRaylyKQOx392OaPpzTuDwCmgizr01Fv/gsUeHtKuajNBx
 7J5KZGwyH0yEX0z1RcaEDnd53I1LOLUDAaMp4GSGpb+EjqcnTRAt33FYOTIeoSuNIxdDILanrny
 7vA
X-Received: by 2002:a05:6870:d886:b0:491:86d7:4ccf with SMTP id
 586e51a60fabf-4fac2e7e894mr614892fac.15.1796942205772; 
 Thu, 10 Dec 2026 14:36:45 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4fadf54167dsm361260fac.15.2026.12.10.14.36.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:36:45 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v2 0/9] net: sunxi: support AC200/AC300 PHYs and H616 EMAC1
Date: Thu, 10 Dec 2026 15:34:59 -0700
Message-Id: <20261210-submit-xpowers-acx00-ephy-mainline-v1-v2-0-8a9d94a39df9@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OwQ6CMAyGX4XsbM3YFNST72E4wChQAxvZECGEd
 7dgvJv08rd/vq+LCOgJg7hFi/A4UiBnOahDJEyT2xqBSs5CSZXEUp0hvIqOBph690YfIDeTlIB
 9M0OXk23JIowxFBVqXZaplvoqmNV7rGjaPY/smxn0RDNs8K3RUBicn/dHxnjr/ZzJn04e3iqlL
 1c8yTQp7jWf26NxncjWdf0APq3liewAAAA=
X-Change-ID: 20261025-submit-xpowers-acx00-ephy-mainline-v1-bfe33dd73039
To: u-boot@lists.u-boot-project.org
Cc: Jerome Forissier <jerome.forissier@arm.com>, 
 Tom Rini <trini@konsulko.com>, Pranav Tilak <pranav.vinaytilak@amd.com>, 
 Sean Anderson <seanga2@gmail.com>, Andre Przywara <andre.przywara@arm.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Simon Glass <sjg@chromium.org>, 
 Johan Jonker <jbx6244@gmail.com>, 
 =?utf-8?q?Jo=C3=A3o_Loureiro?= <joaofl@gmail.com>, 
 Anshul Dalal <anshuld@ti.com>, kongchen <3305708832@qq.com>, 
 Chris Chen <chris-qj.chen@mediatek.com>, 
 Alexey Charkov <alchark@flipper.net>, 
 "Lucien.Jheng" <lucienzx159@gmail.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Daniel Golle <daniel@makrotopia.org>, Peter Robinson <pbrobinson@gmail.com>, 
 Julien Stephan <jstephan@baylibre.com>, 
 David Lechner <dlechner@baylibre.com>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Junhui Liu <junhui.liu@pigmoral.tech>, 
 Lukas Schmid <lukas.schmid@netcube.li>, 
 Neha Malcom Francis <n-francis@ti.com>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, Heiko Schocher <hs@nabladev.com>, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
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

Port the mainline Linux AC200/AC300 PHY initialization to U-Boot using
the Ethernet PHY package bindings. Keep the shared link-side tuning
separate from AC200's I2C register provider and AC300's secondary MDIO
control interface. Resolve the package variant from its configuration
cell before accessing either control path.

Require the described clocks and supplies, apply the calibration and
MII/RMII settings, and propagate initialization failures to the MAC.
Keep the RMII reference clock running between network commands so the
MAC can reset before restarting the PHY.

Add H616 EMAC1 match data for its syscon control register and expose the
EMAC1 and I2C3 pinmux functions. These let the MAC bind to its dedicated
compatible, select the RMII pins and configure the AC200 control bus
through the device tree.

The preparation patches preserve PHY setup errors, release the MDIO bus
after failed PHY setup and add the H616 MAC and pinctrl support. Node-based
NVMEM lookup, an Allwinner SID provider and AC200 register access precede
the PHY driver.

Based on U-Boot v2027.01-rc4, with no external prerequisites.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v2:
- Use the factory TX trim on AC300 and keep the offset on AC200. Warn
  and use +7 if either the factory or adjusted trim is outside 0..+7.
- Rebase onto U-Boot v2027.01-rc4.

---
James Hilliard (8):
      net: phy: check the first status read when resetting a PHY
      net: sun8i-emac: propagate MDIO and PHY setup errors
      pinctrl: sunxi: add H616 I2C3 function
      net: sun8i-emac: add H616 EMAC1 support
      nvmem: add node-based cell lookup helpers
      misc: add Allwinner SID NVMEM provider
      misc: add X-Powers AC200 register provider
      net: phy: add X-Powers AC200/AC300 Ethernet PHY support

Richard Genoud (1):
      pinctrl: sunxi: add the H616 EMAC1 function

 MAINTAINERS                           |   8 +
 drivers/misc/Kconfig                  |  19 ++
 drivers/misc/Makefile                 |   2 +
 drivers/misc/nvmem.c                  |  36 ++-
 drivers/misc/sunxi_sid.c              | 118 ++++++++
 drivers/misc/xpowers-ac200.c          | 148 ++++++++++
 drivers/net/phy/Kconfig               |  10 +
 drivers/net/phy/Makefile              |   1 +
 drivers/net/phy/phy.c                 |  18 +-
 drivers/net/phy/xpowers/Makefile      |   2 +
 drivers/net/phy/xpowers/ac200.c       | 146 ++++++++++
 drivers/net/phy/xpowers/ac300.c       | 249 +++++++++++++++++
 drivers/net/phy/xpowers/acx00.c       | 504 ++++++++++++++++++++++++++++++++++
 drivers/net/phy/xpowers/acx00.h       |  41 +++
 drivers/net/sun8i_emac.c              |  43 ++-
 drivers/pinctrl/sunxi/pinctrl-sunxi.c |   2 +
 include/nvmem.h                       |  41 +++
 include/xpowers-ac200.h               |  34 +++
 18 files changed, 1391 insertions(+), 31 deletions(-)
---
base-commit: ddb50d58ee013903c11cb9a8f066cfe0b845b842
change-id: 20261025-submit-xpowers-acx00-ephy-mainline-v1-bfe33dd73039

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

