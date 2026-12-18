Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1C57606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 13:49:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=s9XXGMn6;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=XdM7D0md
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6EBCC40FC5;
	Fri, 18 Dec 2026 13:49:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mQdIsTUOA1HO; Fri, 18 Dec 2026 13:49:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 73F5B40F8A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797601752;
	b=Ch+jen2HmOOgQPxfPIRZv0nUYbn4vtCyOB5kcXPNNVRt0N8vkqCWksoUdec2e/IU4sMe
	 Fx2I0lNyUelK4PxJlusOKAGMR0jTv7Ljfce6SJGg6pcQ4d0GDMnCSIAaMpTbA3vItP/Zh
	 TcKQ4Sh7q0B5hGHuWb555ztNDaZcbciuoMkTALP2alNCNJWBY8YH545DG3AOM01+SLO+t
	 lxZLTw7zENtOo2f7MdjVX7oXrxmLNm+jF3E+hA5H2rEnHj1rbpqMMJwM+rrn2el7bM2bw
	 4MWXepu1y7bkBH4Rj7qNIP9FOzubdFVLIHV3DMyM+/kzmfY8D2K2GWc5pa0CRJwi6YQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797601752;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=B3znLcfZDlzWF+W6mdS+wdaMbS+t0EqkIPI9o+kF3TA=;
	b=KRwrmdiolCCsc7ZUswVZFMCexI/jyrQFsMYOTJlPP7Iurye4NvlHvPDpco6nZzYEr67V
	 g61LvFTqTxqGVFMf41OOL7vzbyYfPDF8WPZkWaTvlAJTvEmUQIvrIVNatUmCnVvVIW9h0
	 fEn24+6lw9DI8FLHDrcyGjG1v5eu0WR+gUDbkJvT/FDajtYg+ltRg0ZkTn1IAt8cszBJj
	 YoAUFkAxncHNkF89ZjBuadB8UDATzzCq51kfm7rk1xq+8yOYUTrqv6DeL5B4Xiz33Biq8
	 oEHKY4xQ7YPbfca7LPhk1gADNkXX58U7v+vLKs/DEQhBMPUSVN1Sx5bo9WtqoK+35LQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=XdM7D0md;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797601752;
	bh=B3znLcfZDlzWF+W6mdS+wdaMbS+t0EqkIPI9o+kF3TA=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=s9XXGMn65oP18vrRmWTzBtd9NQB0mdmwNdGIZ6VAu0IdE4tl5NAvhp3N7XqNWteBo
	 FMlRtw9MYet2QymtHKBLboc8rZ137NUo+a7T3bzoe4uHTeEfr9JFYjSaNCum5uh9m2
	 z0YZOLbQyyi1BdN+AKhAqMzY16KHR/fZzlqIcc0dnYDmK7ny5jwWe/Asu/znyspLnr
	 kxV3SrRtFiKcc0yiZgz2wz1B0IzUEvKf9obV60X/2A6g3OL5PG+RRXMwtEB8ojDOQK
	 oJ+2e7LctvalJ+yQsHyg8T8+cVHaAkrdQ+FotfwfJjBWaQbbuGSFgm4c5xpYTnos4P
	 5cqxj5LyRl7dw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 73F5B40F8A;
	Fri, 18 Dec 2026 13:49:12 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 00BE2475
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:49:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DAF6F40F83
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:49:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oXAEetTelH8h for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 13:49:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9739940C6E
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=148.251.105.195
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.251.105.195;
 helo=bali.collaboradmins.com; envelope-from=arnaud.ferraris@collabora.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=collabora.com header.i=@collabora.com
 header.a=rsa-sha256 header.s=mail header.b=XdM7D0md
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9739940C6E
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:49:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797601744;
 bh=+iMRnWA56Gvv+nPHux9q3+HL0nZIs6p0JykYOWgADOs=;
 h=From:Subject:Date:To:Cc:From;
 b=XdM7D0mdzzN5j1EN08UrK71+Cp+MiCo4OYb6O/8VGZaUeZnaoeg/ieo26rIbzFu1R
 Q0hqYChiJipxPhxeN9J4S1YyIHf4Cmu5L9buHmHgrYc1DUaPwoSqTBFHjmhWTpMSf8
 74+4Sryy0SKNFokeP1Hy7YX1Dpbjz19R8bPe1I8YjW3uXMWgLQs0VYULGxKWI53xU0
 ezzYVjj6dR143fPuqAocxDB10RXzinmlMuAlULkvfBuAYUDDniSaM/UJ715xEsPVcP
 0f3cSKhdPdBXDN44QzkXT1pm1IhURCH1vGzzSxK2ajcEKdz0zk+80cQuqNSkoj7ypV
 dQySZGL/eivgQ==
Received: from johnny.home (unknown [100.64.1.83])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: aferraris)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 27B8B17E0749;
 Fri, 18 Dec 2026 14:49:04 +0100 (CET)
From: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Subject: [PATCH v2 0/4] clk: mediatek: add support for the MT8196 SoC
Date: Fri, 18 Dec 2026 14:48:50 +0100
Message-Id: <20261218-mt8196-clk-v2-0-1b17d6d19586@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22Nyw6CMBBFf4XM2ppOQRRX/odh0ccgVaCmrURD+
 u8W3Lo8ybnnLhDIWwpwLhbwNNtg3ZRB7ArQvZxuxKzJDIKLGgVWbIwnbGqmhwfD44FKzqlEVUM
 ePD119r3Fru2Pw0vdSce1sBq9DdH5z/Y24+r9Dc/IOMOmI2OkqlA0F+2GQSrn5V67EdqU0heRm
 qDyugAAAA==
X-Change-ID: 20261214-mt8196-clk-175e300e31b6
To: GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, 
 Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 David Lechner <dlechner@baylibre.com>, 
 Julien Stephan <jstephan@baylibre.com>, Tom Rini <trini@konsulko.com>, 
 Macpaul Lin <macpaul.lin@mediatek.com>, 
 "irving.ch.lin" <irving-ch.lin@mediatek.com>, 
 Arnaud Ferraris <arnaud.ferraris@collabora.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1769;
 i=arnaud.ferraris@collabora.com; h=from:subject:message-id;
 bh=+iMRnWA56Gvv+nPHux9q3+HL0nZIs6p0JykYOWgADOs=;
 b=kA0DAAgB0+u1lmu5kZYByyZiAGslOc6gx9kDO7DZgd+uHmJB5prXdi6dd6iotmRKXWJw99DGB
 IkCMwQAAQgAHRYhBHlts5PcP/QCIrbqItPrtZZruZGWBQJrJTnOAAoJENPrtZZruZGWRmMQAKzH
 DclNaFDGVWCRxWU7bjtkitETqHqxZbSQHtCLy4bLdYgg2FjNu42hkqF4z3VEO9CGb4hVcKzWGxf
 KpUqAgCMdb3Me+b1OmeNUqVKOwZXqmX2kUSzhh2k+uubo89QaohbO/L6FjjtuujpRmCno3JJLSo
 6yUSg6VhZpaPTbY8VdJWHPZKF7lIGqHEbWAdMvcRiSmZlu6F9VqhDfootLF8yPFB5trVvZAqLaT
 p8kIVOu3DfVkLEjBttFyWSiGlvYWm7PQuvMII7IsqcC8dicmIDT09046oXToA/HBIdEVnxWy3I3
 u7k6byh38k+SsrXeh0RhrVyVWEfiLKXh5lX9Wlxz+rJQV0BzpRgboz+FigPRhS12epVFjBFeib3
 d+mmYsnJIpMVE6yK2AeLcZhyoMVSW7wnpFGnQG7HE3IESxFuWy86MMetg1AxxA0ps/EoyKxg1A2
 4C21CbN7saHTBvKcl2gKDfcR1VA/oFZOD3C3f83SDJQ19MrLktMiA1ShryFPzJJcicN/Lxo+id6
 Z7A06raCEBhzgbZY/IKji3ma0B6+Fjr4kOHq6jNLjFdguMJK3fbVgXd5Jb2RnlD45V6fKhFscZO
 xweJuCedNnShbyv1uHKG6vEO9n+WYOWLgoEX4p7c6B+9SVzjYs6yW3H64LUyB2mDh+0XUwmvUp8
 mh7jO
X-Developer-Key: i=arnaud.ferraris@collabora.com; a=openpgp;
 fpr=796DB393DC3FF40222B6EA22D3EBB5966BB99196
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds a clock driver for the MediaTek MT8196 SoC,
implementing only a subset of the available clocks in order to avoid
unneeded complexity: while this SoC has 2 APMIXEDSYS & TOPCKGEN blocks,
the second ones are dedicated to managing clocks for the display and
multimedia (camera, vcodecs...) subsystems.

Similarly, multiple clock blocks are dedicated to subsystems for which
there isn't any driver in U-Boot (e.g. PCI Express) for this SoC family
and were therefore ignored as well.

Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
---
Changes in v2:
- Added support for mux/gates controlled through the HW voter
- Added support for muxes using the FENC status register
- Converted relevant mux/gates so they use the HW voter and/or FENC
- Added support for imp-iic-n clocks, which are HWV-controlled
- Fixed unimplemented clock parents not being listed by declaring them
  as VOID_PARENT
- Link to v1: https://patch.msgid.link/20261214-mt8196-clk-v1-0-19feddab4129@collabora.com

---
Arnaud Ferraris (4):
      clk: mediatek: add support for set/clear PLL enable registers
      clk: mediatek: add support for mux with set/clr/upd and FENC
      clk: mediatek: add support for mux/gates with HW voter and FENC
      clk: mediatek: add support for the MT8196 SoC

 drivers/clk/mediatek/Makefile     |    1 +
 drivers/clk/mediatek/clk-mt8196.c | 2037 +++++++++++++++++++++++++++++++++++++
 drivers/clk/mediatek/clk-mtk.c    |   88 +-
 drivers/clk/mediatek/clk-mtk.h    |   59 +-
 4 files changed, 2164 insertions(+), 21 deletions(-)
---
base-commit: 2b2a68fd2c84d9a75fa39025cb9168cf7f3def86
change-id: 20261214-mt8196-clk-175e300e31b6

Best regards,
--  
Arnaud Ferraris <arnaud.ferraris@collabora.com>

