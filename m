Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5E6C606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 17:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LcHDVkBC;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=be1r+Yhs
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7671180AE6;
	Wed, 23 Dec 2026 17:03:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MnzBA9y084dJ; Wed, 23 Dec 2026 17:03:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 27B4D80E51
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798045403;
	b=r5vgoM+8kRyIzSgSKbJaTyMF1qz9K3ebxKkd2HzILLlEIj8AjF4urMZtg1+PPa8lWHCU
	 C5S36mmQhHZB+vjOJzcDQ6duaLITd40DK1OcrzIAKTZTmqWXWE1hIilUv7BG9DnhenhpK
	 GhpIDslkMbxWdSY2Q0yPmFm27uSi7beOS26ONLu//ivBX0mFjCW62NLXOwGQDPrInJNC5
	 GDWdVbKOF1zRouNDhS799XjhGvuj/wkX6plNTttMtTJd1OSXMvNjuO/bm8eU0I2fwYS+h
	 efG7pG5vQWejZJghZ8uU91FyPnkWJ9Z/cfEmhbCGi7an7kpX9KrOZ0+3VVi8XzdkguQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798045403;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=TDqkq43PAUUhK7dbgCPUXgN4aIY801JZCC18WCN/0GI=;
	b=YZTph/YL72PJjaGKpfsQCUA6HbEIW6a8pvLz9cXjabbh1EwnCfUdNy7q3rAVf/e+p4mG
	 9eW9FBFTvGucFfaRHmdzo+t5eeLQRPq9SbnJ5b+39oW5jlBaXec2FESESfeFzGRa4DQmx
	 gWTuRqxYZPYvZnxCpjN5j5PD9m1IjKrDhGbv7ps+gWYMPH3BQ8jUCyk8Cd72ZDjvMPjXP
	 UA3xlrvU7wxzqnSoaSYit5JYVx+sCL4kY32+AmIcezAgAINh/cY5wdyjIyZFrUSmwCcDC
	 JwkOF1DAnkDOgPMSrJ9SIwCNABlSXp+zzJ5CW697SLJ7n7mKg3tj7jFo4WrIcDSFUpQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798045403;
	bh=TDqkq43PAUUhK7dbgCPUXgN4aIY801JZCC18WCN/0GI=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=LcHDVkBCUulZIYcTuU9JJgbdaZOk63l7/GMa1vnY458Wc9I/0x3HrueHhwFIRpK/S
	 RQz/xuFx99ooNeBUXbBfd+brxK9Yk5qqHFERVno7W7OozYgVohGr6j6kSHYxRchzIU
	 F1XvPVZMRoriEwM8EWwoPMLtYm3X6biSfG0m75mL3kosP6hBwbk9D1iQRV2QGvcjfb
	 pIckoYRZNMveD1VnQZ1/3qzLwzVN+EnmWwQtx47o38j74wThIOcSx1KyhiQkh3tBg7
	 9qOsSULFHGca+rXTL+6V+N/7jHUyKB1TqiT4V5vxr2oUHGpTFpid4VHSdfPChc+NcW
	 xLkQBCsznJ6Qw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 27B4D80E51;
	Wed, 23 Dec 2026 17:03:23 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C6230352
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 16:56:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B780D40198
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 16:56:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qnkbw-TD95BA for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 16:56:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 216D540098
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=alchark@flipper.net; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=flipper.net
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256
 header.s=google header.b=be1r+Yhs
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 216D540098
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 16:56:08 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bd8159a322so16581855e9.1
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 08:56:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=flipper.net; s=google; t=1798044966; x=1798649766;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=TDqkq43PAUUhK7dbgCPUXgN4aIY801JZCC18WCN/0GI=;
 b=be1r+Yhs8EekblerbQNkWf8w3LS4l0k9PX4ZsTDXX/gALknk4U+kdPMpU0Esw//yRe
 nFOkAr9SgmsZzn8+WDOBGTVwcEBK0dniMya97mi+gcuVzKnzxz4O2V78b08CRpB6aUQ0
 wU27GUdPQCb0KPw2rTCqDUhVhIcLfRAE7IbbyflH7YtBpsOJpiR27opJdEe6zd3gRnZZ
 WRPEnorPdm69zUtl08rfy5BF44YAOnInOoDl5LMsjwVNLuiYvBSHVeCNHaUSKviv7ExM
 NAbK9z2s5a9eGlblJORmBdvaiWrkFVdpPowViz3e8IhgRNcPsPi9+N/d50DeFwW4cd+w
 kEOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798044966; x=1798649766;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=TDqkq43PAUUhK7dbgCPUXgN4aIY801JZCC18WCN/0GI=;
 b=VPUU3zmM4tdW02bnLozAKzmYYkg4EQ5uZA49qqDEiUAZCEyxs4dqAv7cz70FHQNkSG
 3lPWt5d1mhj32hRo/36PEmIxQKlWHpxHXFrvoVqDrrc9QCChwsFYW4MIdsqooLOZ8jxv
 KLzQkEolhX8ptB9tr71Voyu5/JbszLTOqngjRQIfmfx9Z3aGIdZVoT9x/3vtvkfmxhsi
 gshjNaZGJuW0bjWPH/cUikjgZ8V4dYdYyd6sJouh5NBu5ONo2FxoV6DrEo+VTGA6sWEW
 QLvz3NmpRczGhIQDy3lsHi0LwPMaprcZxjLMyt0T1d1aRvEie8i3ngLr7fiO/xBtWBUs
 qIRQ==
X-Gm-Message-State: AB4q+uHCc1r5NbeYYFEQ2UYNi95CyZwp2fHURSqG9Lx8Fv6caW+wfPD4
 7jS6BFG3D/+DWnF+kooyXwcTiY3D8Zz3qVnSxcCJUqiYM/u2BqN//+XPrv3b5pZHrK8=
X-Gm-Gg: AZFdTZe8YhbWJpdd0s3rLzF6fa4XMb0Vx017YaaT1nIQmZythi2dnAXZqyebr42ZYNG
 Prg/sW8hwRUlZY0I84ZlNbanQkIQEQBD699DcGdfYeS4dBOvgqlae/niskbwsFO4oMxoSb7lrXF
 bCOV2/hvNxOYWXO3Ia8fENPe+62n75NPVfLC8pCeBQUfxGcx5J0bfayDQ9AwtSYX9u3bTnbHrRk
 UkQPCSm5yE8t2gkqqM/LQJFBogEEdbcNOzJLqoJZvMl7odwKSl49fEnYptGRN+IgBKAUzch5swZ
 I17xuTzFJZouNtYy8wE+GFYf/gN/xpGm+aulr3CEhxHKKcg+iMVOa+KL6s/fSRHWnaUGHUsOU/5
 4a0FGmx83SS6X8bbPmmM1OkD5fy6uWS/hM7GSirKuOGoqR8i8KAYN934kEre70gw0u2faHNTEdC
 pJQv5/KfLXI7P1sGXPktOoAAysj9/lWMpJYOUku7xO1+JPq5cp7FDbGtGoYvZ6vYw71CADD/AFQ
 Ul2tHMXhoaHIcAnWiYR3LxMLN0zqplgmUw0ppm8PFhsOWmYTDLqcxZxnU2Z7vLqAjVjKjm5ouwm
 N82joXEPpysuUUCx5Xazdj/LVkXjJ8CHdbpFfaRvhb99F6iAdmXXyAwZsuQnElGt+ydCV9JwFlX
 7+e2Qhwyhm84bCyr/c9nV41wCUbmI
X-Received: by 2002:a05:600c:46d0:b0:4bd:ceba:e606 with SMTP id
 5b1f17b1804b1-4bdcf8d0975mr121037795e9.23.1798044966423; 
 Wed, 23 Dec 2026 08:56:06 -0800 (PST)
Received: from alchark-surface.localdomain (bba-83-110-133-2.alshamil.net.ae.
 [83.110.133.2]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1420635cfsm5372315f8f.29.2026.12.23.08.55.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 08:56:06 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Subject: [PATCH v3 0/2] rockchip: Use one memory layout for the default
 load addresses
Date: Wed, 23 Dec 2026 20:55:50 +0400
Message-Id: <20261223-rk3576-load-addr-v3-0-7060581565ad@flipper.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33NQQ6CMBQE0KuQrv2m/S0orryHcVHaj1QJkBYbD
 eHuUtxoYlxOMvNmYoG8o8AO2cQ8RRdc3y1BbjJmGt1dCJxdMkOOheAowN9kviug7bUFba0HJDS
 SpM1LrdgyGzzV7rGSp/M7h3t1JTMmJzUaF8beP9fPKFLvDx8FCMBK7itZcqW0OdatGwby245Gl
 g4ifhLyB4HAwaJWqAWV3NbfxDzPL+qrnikHAQAA
X-Change-ID: 20261021-rk3576-load-addr-2e2c3e3d59a4
To: u-boot@lists.u-boot-project.org, Jonas Karlman <jonas@kwiboo.se>, 
 Kever Yang <kever.yang@rock-chips.com>, Quentin Schulz <u-boot@0leil.net>, 
 Quentin Schulz <quentin.schulz@cherry.de>
Cc: Tom Rini <trini@konsulko.com>, Alexey Charkov <alchark@flipper.net>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Coia Prant <coiaprant@gmail.com>, Chris Morgan <macromorgan@hotmail.com>, 
 Frank Wunderlich <frank-w@public-files.de>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, Andy Yan <andyshrk@163.com>, 
 Liangbin Lian <jjm2473@gmail.com>, Joseph Chen <chenjh@rock-chips.com>, 
 Tianling Shen <cnsztl@gmail.com>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@linaro.org>, 
 Chukun Pan <amadeus@jmu.edu.cn>, Klaus Goger <klaus.goger@cherry.de>, 
 Heiko Stuebner <heiko.stuebner@cherry.de>, Nick Xie <nick@khadas.com>, 
 Jacobe Zang <jacobe.zang@wesion.com>, Jiehui He <jiehui.he@foxmail.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Peter Robinson <pbrobinson@gmail.com>, 
 Jagan Teki <jagan@amarulasolutions.com>, John Clark <inindev@gmail.com>, 
 Deepak Das <deepakdas.linux@gmail.com>, Alexandre Vicenzi <linux@alxd.me>, 
 David Bauer <mail@david-bauer.net>, Xiaobo Tian <peterwillcn@gmail.com>, 
 Sebastian Kropatsch <seb-dev@mail.de>, Ilya Katsnelson <me@0upti.me>, 
 Dennis Gilmore <dennis@ausil.us>, Niu Zhihong <zhihong@nzhnb.com>, 
 Suniel Mahesh <sunil@amarulasolutions.com>, 
 Nicolas Frattaroli <frattaroli.nicolas@gmail.com>, 
 Tom Fitzhenry <tom@tom-fitzhenry.me.uk>, Loic Devulder <ldevulder@suse.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Levin Du <djw@t-chip.com.cn>, 
 Fabio Estevam <festevam@nabladev.com>, 
 Akash Gajjar <gajjar04akash@gmail.com>, 
 Maxim Moskalets <maximmosk4@gmail.com>, FUKAUMI Naoki <naoki@radxa.com>, 
 Christopher Obbard <chris.obbard@oss.qualcomm.com>, 
 Banglang Huang <banglang.huang@foxmail.com>, 
 Eugen Hristev <ehristev@kernel.org>, 
 "Matwey V. Kornilov" <matwey.kornilov@gmail.com>, 
 Jianfeng Liu <liujianfeng1994@gmail.com>, Lin Huang <hl@rock-chips.com>, 
 Michael Trimarchi <michael@amarulasolutions.com>, 
 Elon Zhang <zhangzj@rock-chips.com>, Joshua Riek <jjriek@verizon.net>, 
 Johan Jonker <jbx6244@gmail.com>, Martin Herren <sputnik@on-the-web.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=13397; i=alchark@flipper.net; 
 h=from:subject:message-id;
 bh=BfMxAqwc2nwwEhQfsk2aTmi4sBINSAOZ1TYuG92OKsE=; 
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRr/5W9vbqc1aTV71LVtV0uMbonbuyyEbkXVF7N5Z4k8
 txz0tXSjoksDGJcDJZiiixzvy2xnWrEN2uXh8dXmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 0EjHWMeIgYtTAKY6eBcjw3o9bvE2USmu61cMOPVmZdWtU9yfmPx1khL/CvZX6RfONTIyzHKYeV3
 p/4dddmaZxjfUU3Yc4+5NaRcwTDz6Qjgz/vBbNgA=
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5
X-Mailman-Approved-At: Wed, 23 Dec 2026 17:03:21 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

v1 moved SYS_LOAD_ADDR on RK3576 only. As Jonas pointed out, the other
SoCs using ROCKCHIP_COMMON_STACK_ADDR share the same DRAM layout, so since
v2 this series gives all of them a common SYS_LOAD_ADDR default, and
applies the same treatment to the default environment, which so far came
in three different variants.

The resulting layout, as offsets from the start of DRAM:

  0x00000000  SPL, then TF-A from 0x40000 (first 2 MiB reserved)
  0x00200000  SPL: RAM boot FIT (SPL_LOAD_FIT_ADDRESS)
              U-Boot: scriptaddr, pxefile_addr_r, fdt_addr_r,
                      fdtoverlay_addr_r
  0x00600000  U-Boot: kernel_addr_r
  0x00800000  SPL: U-Boot proper (TEXT_BASE)
  0x03b00000  SPL: stack (1 MiB allowed, grows down from the heap),
              heap from 0x03c00000, BSS up to 0x03f88000
  0x04000000  SYS_LOAD_ADDR (SPL staging buffer, U-Boot loadaddr)
  0x05000000  U-Boot: kernel_comp_addr_r (64-bit),
                      ramdisk_addr_r (32-bit)
  0x0b000000  U-Boot: ramdisk_addr_r (64-bit)

SPL stages the data of a GZIP or LZMA compressed FIT image at
SYS_LOAD_ADDR before unpacking it. On PX30, RK3328 and RK3399 the old
0x800800 has sat inside U-Boot proper since TEXT_BASE moved to 8 MiB, so
enabling SPL_GZIP or SPL_LZMA there makes SPL unpack U-Boot over its own
input. Elsewhere, the old values cap a RAM boot FIT at 6-10 MiB. 64 MiB
is the first round address above SPL's own memory, which already caps a
RAM boot FIT at some 57 MiB, and still leaves room to stage into on RK3506
boards with 128 MiB of DRAM.

The environment layout keeps loadaddr out of the windows the other
addresses need, and puts the ramdisk last, as the largest image in distro
setups, so it extends up to U-Boot proper on every board. 32-bit SoCs get
no kernel_comp_addr_r, which only booti uses, so their ramdisk starts low
enough for boards with 128 MiB of DRAM. On larger boards this trades some
headroom for the uncompressed kernel: 74 MiB in bootstd flows, which
never use loadaddr, where most SoCs had 128 MiB. As far as I can tell,
this is the only way to make the layout uniform across every board with
the common memory layout, the small RK3506 ones included. I'd like to
follow up with an RFC series that sizes the load windows at runtime from
the available DRAM, so that boards with more memory can again afford
larger images.

OP-TEE, when present, is a FIT loadable that SPL places at its link
address: 768 MiB into DRAM for upstream OP-TEE, clear of everything above,
and 132 MiB for the rkbin binaries, which the default environment does not
account for, as before. The SPL staging buffer cannot reach either, since
in the FITs binman generates the only compressed image, U-Boot proper (or
the kernel, with the Falcon mode series [1]), loads before any TEE.

Tested with buildman on all 156 Rockchip boards, and on Flipper One rev.
F0B1C2 and F0B0C1 (RK3576), RAM booting from maskrom: BLS boot of a
compressed kernel through booti, a zstd compressed U-Boot proper, and
Falcon mode [1] with a zstd compressed kernel, both staged at
SYS_LOAD_ADDR.

CI for this series: https://git.u-boot-project.org/u-boot/contributors/alchark/u-boot/-/pipelines/2576

[1] https://patch.msgid.link/20260731-atf-falcon-v2-0-acb97c172993@flipper.net

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
Changes in v3:
- Squash the SYS_LOAD_ADDR and env layout patches, so that no commit
  leaves loadaddr overlapping the other load addresses (Quentin)
- Put ramdisk_addr_r above kernel_comp_addr_r on 64-bit SoCs, and drop
  kernel_comp_addr_r on 32-bit ones, so that the ramdisk is not capped at
  96 MiB (Quentin)
- Fail the build on an unknown DRAM base instead of assuming 0 (Quentin)
- Drop SYS_LOAD_ADDR from the graperain-g3568-v2 and orangepi-5-pro
  defconfigs, added since v2 (Quentin)
- Clarify the SYS_LOAD_ADDR rationale in the commit message (Quentin)
- Link to v2: https://patch.msgid.link/20261023-rk3576-load-addr-v2-0-d2a42a1e90df@flipper.net

Changes in v2:
- Set SYS_LOAD_ADDR from a Kconfig default for every SoC with the common
  memory layout, instead of in each defconfig (Jonas)
- Move it to 64 MiB into DRAM (0x44000000 on RK3576, was 0x48000000)
- Add a shared default env memory layout for the same SoCs
- Link to v1: https://patch.msgid.link/20261021-rk3576-load-addr-v1-1-2b38b39044ac@flipper.net

---
Alexey Charkov (2):
      rockchip: Define the env memory layout before rockchip-common.h
      rockchip: Use one default load address layout on common-stack SoCs

 arch/arm/mach-rockchip/Kconfig                |  5 +++
 configs/9tripod-x3568-v4-rk3568_defconfig     |  1 -
 configs/anbernic-rg-ds-rk3568_defconfig       |  1 -
 configs/anbernic-rgxx3-rk3566_defconfig       |  1 -
 configs/bpi-r2-pro-rk3568_defconfig           |  1 -
 configs/chromebook_bob_defconfig              |  1 -
 configs/chromebook_kevin_defconfig            |  1 -
 configs/cm3588-nas-rk3588_defconfig           |  1 -
 configs/coolpi-4b-rk3588s_defconfig           |  1 -
 configs/coolpi-cm5-evb-rk3588_defconfig       |  1 -
 configs/coolpi-cm5-genbook-rk3588_defconfig   |  1 -
 configs/eaidk-610-rk3399_defconfig            |  1 -
 configs/easepi-r1-rk3568_defconfig            |  1 -
 configs/evb-px30_defconfig                    |  1 -
 configs/evb-rk3308_defconfig                  |  1 -
 configs/evb-rk3328_defconfig                  |  1 -
 configs/evb-rk3399_defconfig                  |  1 -
 configs/evb-rk3568_defconfig                  |  1 -
 configs/evb-rk3588_defconfig                  |  1 -
 configs/fastrhino-r66s-rk3568_defconfig       |  1 -
 configs/ficus-rk3399_defconfig                |  1 -
 configs/firefly-px30_defconfig                |  1 -
 configs/firefly-rk3288_defconfig              |  1 -
 configs/firefly-rk3399_defconfig              |  1 -
 configs/gameforce-ace-rk3588s_defconfig       |  1 -
 configs/generic-rk3328_defconfig              |  1 -
 configs/generic-rk3399_defconfig              |  1 -
 configs/generic-rk3528_defconfig              |  1 -
 configs/generic-rk3568_defconfig              |  1 -
 configs/generic-rk3576_defconfig              |  1 -
 configs/generic-rk3588_defconfig              |  1 -
 configs/graperain-g3568-v2-rk3568_defconfig   |  1 -
 configs/hinlink-h28k-rk3528_defconfig         |  1 -
 configs/jaguar-rk3588_defconfig               |  1 -
 configs/khadas-edge-captain-rk3399_defconfig  |  1 -
 configs/khadas-edge-rk3399_defconfig          |  1 -
 configs/khadas-edge-v-rk3399_defconfig        |  1 -
 configs/khadas-edge2-rk3588s_defconfig        |  1 -
 configs/lckfb-tspi-rk3566_defconfig           |  1 -
 configs/leez-rk3399_defconfig                 |  1 -
 configs/lubancat-2-rk3568_defconfig           |  1 -
 configs/miqi-rk3288_defconfig                 |  1 -
 configs/mnt-reform2-rk3588_defconfig          |  1 -
 configs/nanopc-t4-rk3399_defconfig            |  1 -
 configs/nanopc-t6-rk3588_defconfig            |  1 -
 configs/nanopi-m4-2gb-rk3399_defconfig        |  1 -
 configs/nanopi-m4-rk3399_defconfig            |  1 -
 configs/nanopi-m4b-rk3399_defconfig           |  1 -
 configs/nanopi-m5-rk3576_defconfig            |  1 -
 configs/nanopi-neo4-rk3399_defconfig          |  1 -
 configs/nanopi-r2c-plus-rk3328_defconfig      |  1 -
 configs/nanopi-r2c-rk3328_defconfig           |  1 -
 configs/nanopi-r2s-plus-rk3328_defconfig      |  1 -
 configs/nanopi-r2s-rk3328_defconfig           |  1 -
 configs/nanopi-r3s-rk3566_defconfig           |  1 -
 configs/nanopi-r4s-rk3399_defconfig           |  1 -
 configs/nanopi-r5c-rk3568_defconfig           |  1 -
 configs/nanopi-r5s-rk3568_defconfig           |  1 -
 configs/nanopi-r6c-rk3588s_defconfig          |  1 -
 configs/nanopi-r6s-rk3588s_defconfig          |  1 -
 configs/nanopi-r76s-rk3576_defconfig          |  1 -
 configs/nanopi-zero2-rk3528_defconfig         |  1 -
 configs/neu6a-io-rk3588_defconfig             |  1 -
 configs/neu6b-io-rk3588_defconfig             |  1 -
 configs/nova-rk3588s_defconfig                |  1 -
 configs/odroid-go2_defconfig                  |  1 -
 configs/odroid-m1-rk3568_defconfig            |  1 -
 configs/odroid-m1s-rk3566_defconfig           |  1 -
 configs/odroid-m2-rk3588s_defconfig           |  1 -
 configs/omni3576-rk3576_defconfig             |  1 -
 configs/orangepi-3b-rk3566_defconfig          |  1 -
 configs/orangepi-5-max-rk3588_defconfig       |  1 -
 configs/orangepi-5-plus-rk3588_defconfig      |  1 -
 configs/orangepi-5-pro-rk3588s_defconfig      |  1 -
 configs/orangepi-5-rk3588s_defconfig          |  1 -
 configs/orangepi-5-ultra-rk3588_defconfig     |  1 -
 configs/orangepi-r1-plus-lts-rk3328_defconfig |  1 -
 configs/orangepi-r1-plus-rk3328_defconfig     |  1 -
 configs/orangepi-rk3399_defconfig             |  1 -
 configs/pinebook-pro-rk3399_defconfig         |  1 -
 configs/pinephone-pro-rk3399_defconfig        |  1 -
 configs/pinetab2-rk3566_defconfig             |  1 -
 configs/powkiddy-x55-rk3566_defconfig         |  1 -
 configs/puma-rk3399_defconfig                 |  1 -
 configs/px30-core-ctouch2-of10-px30_defconfig |  1 -
 configs/px30-core-ctouch2-px30_defconfig      |  1 -
 configs/px30-core-edimm2.2-px30_defconfig     |  1 -
 configs/qnap-ts433-rk3568_defconfig           |  1 -
 configs/quartz64-a-rk3566_defconfig           |  1 -
 configs/quartz64-b-rk3566_defconfig           |  1 -
 configs/quartzpro64-rk3588_defconfig          |  1 -
 configs/radxa-cm3-io-rk3566_defconfig         |  1 -
 configs/radxa-e20c-rk3528_defconfig           |  1 -
 configs/radxa-e25-rk3568_defconfig            |  1 -
 configs/radxa-zero-3-rk3566_defconfig         |  1 -
 configs/ringneck-px30_defconfig               |  1 -
 configs/roc-cc-rk3308_defconfig               |  1 -
 configs/roc-cc-rk3328_defconfig               |  1 -
 configs/roc-pc-mezzanine-rk3399_defconfig     |  1 -
 configs/roc-pc-rk3399_defconfig               |  1 -
 configs/roc-pc-rk3576_defconfig               |  1 -
 configs/roc-pc-rk3588s_defconfig              |  1 -
 configs/rock-2-rk3528_defconfig               |  1 -
 configs/rock-3a-rk3568_defconfig              |  1 -
 configs/rock-3b-rk3568_defconfig              |  1 -
 configs/rock-3c-rk3566_defconfig              |  1 -
 configs/rock-4c-plus-rk3399_defconfig         |  1 -
 configs/rock-4d-rk3576_defconfig              |  1 -
 configs/rock-4se-rk3399_defconfig             |  1 -
 configs/rock-5-itx-rk3588_defconfig           |  1 -
 configs/rock-5c-rk3588s_defconfig             |  1 -
 configs/rock-pi-4-rk3399_defconfig            |  1 -
 configs/rock-pi-4c-rk3399_defconfig           |  1 -
 configs/rock-pi-e-rk3328_defconfig            |  1 -
 configs/rock-pi-e-v3-rk3328_defconfig         |  1 -
 configs/rock-pi-n10-rk3399pro_defconfig       |  1 -
 configs/rock-pi-s-rk3308_defconfig            |  1 -
 configs/rock-s0-rk3308_defconfig              |  1 -
 configs/rock5a-rk3588s_defconfig              |  1 -
 configs/rock5b-rk3588_defconfig               |  1 -
 configs/rock64-rk3328_defconfig               |  1 -
 configs/rock960-rk3399_defconfig              |  1 -
 configs/rockpro64-rk3399_defconfig            |  1 -
 configs/sige1-rk3528_defconfig                |  1 -
 configs/sige5-rk3576_defconfig                |  1 -
 configs/sige7-rk3588_defconfig                |  1 -
 configs/soquartz-blade-rk3566_defconfig       |  1 -
 configs/soquartz-cm4-rk3566_defconfig         |  1 -
 configs/soquartz-model-a-rk3566_defconfig     |  1 -
 configs/tiger-rk3588_defconfig                |  1 -
 configs/tinker-rk3288_defconfig               |  1 -
 configs/tinker-s-rk3288_defconfig             |  1 -
 configs/toybrick-rk3588_defconfig             |  1 -
 configs/turing-rk1-rk3588_defconfig           |  1 -
 include/configs/px30_common.h                 | 12 --------
 include/configs/rk3036_common.h               | 14 ++++-----
 include/configs/rk3066_common.h               | 14 ++++-----
 include/configs/rk3128_common.h               | 14 ++++-----
 include/configs/rk3188_common.h               | 14 ++++-----
 include/configs/rk322x_common.h               | 14 ++++-----
 include/configs/rk3288_common.h               | 18 ++++++-----
 include/configs/rk3308_common.h               | 12 --------
 include/configs/rk3328_common.h               | 12 --------
 include/configs/rk3368_common.h               | 14 ++++-----
 include/configs/rk3399_common.h               | 12 --------
 include/configs/rk3506_common.h               | 12 --------
 include/configs/rk3528_common.h               | 12 --------
 include/configs/rk3568_common.h               | 12 --------
 include/configs/rk3576_common.h               | 12 --------
 include/configs/rk3588_common.h               | 12 --------
 include/configs/rockchip-common.h             | 44 +++++++++++++++++++++++++++
 include/configs/rv1108_common.h               | 12 ++++----
 include/configs/rv1126_common.h               | 18 +++++------
 153 files changed, 116 insertions(+), 306 deletions(-)
---
base-commit: 904d52b8cc8ae5e7983fc2a328a1fde200702c93
change-id: 20261021-rk3576-load-addr-2e2c3e3d59a4

Best regards,
--  
Alexey Charkov <alchark@flipper.net>

