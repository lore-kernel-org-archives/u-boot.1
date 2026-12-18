Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E84606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 14:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YK3/AVlY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4DA1282109;
	Fri, 18 Dec 2026 14:19:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JkyHa195v8VR; Fri, 18 Dec 2026 14:19:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 82BAA82126
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797603565;
	b=N/6DZV/qjpXWxD9OwZ2nHcohS8fZgxvBCGwbvxRIksraRbJEv9FdUM03oa9AjjNetjzn
	 aqy8H1V2qIiahgjoOGP+9VwypiasnGpo0/bDF5mf8P4CGQmhueHcCqVxumMp4L+XYD9ld
	 eqX31z42M/w+5KvwmWqg5x280pUxrGMymO4ocKfW4zk5zX+Vo/JJcJz6KAzKi369HOXM4
	 dg/6MVlCDCoG6+jsD3jtecBfq0vzFjmgEnqPucL0oBzBHRKYq402JSCRpCBnnN+ed06si
	 QK8mqo6Ytj7Kz07nOfGTyQBoHgR+xjHvm+1ezEd4mzKQ+GA1ZVJ6sO50BsR01soqK5A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797603565;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=B3Nywoay5hEZTkt9McsFMxBlWTcUa6dP3MUg4C7ZjHI=;
	b=W5lEA6qVa7EjCzJls6Spyv9wd8XLuDOK2U6kpsS0Aoi17tUdohT56ipxhPazJJ0UiPP+
	 /Jvjjy0gLw7JSbRcstiku7GecopnkeNEG/0gY7NxUG7TSZ/ih8pHlhM6KvgqRWgva0sws
	 17julP5cpE5WrZhUdcofKnQGHvGi4XuJATs3YHatqq6CqDWJhFU1bvzKgey6/p/IoMm0S
	 1CjhoCPFusEJDHTPo7SIc90r+7zL/szl2CkOhYujec8sf3VgYLE6JoGdhr3MAZ46Lkqo+
	 N8P23OcYjtJkn18yd5vKYFbamcxIEGPYGTemK+Hfs64w+Ofwl9UT6CmCGC5CQb/052A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797603565;
	bh=B3Nywoay5hEZTkt9McsFMxBlWTcUa6dP3MUg4C7ZjHI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YK3/AVlYNm6ups3+oKobgLWywpZfSQWEoUYuwrfEiMcDslNGvX6ZO4bTJi1jW45uK
	 OsDCoC6LEs8wDFBJ6XiwZzOZIMitd0P6fBcfj0DvScrmXOpwRgWUBVeXEXCGR+xJcx
	 DtKgjx5p4iE39WMuXGEPzGpQd06CmJW+EQD4qOpSuOAfe/CHZuBUC07NuE/XZ6VBGe
	 eNLPylowRJ+L4iZkBN8jS475OXl3s0cCMSxL/AP+JGViGZeZI518s+JOUApHvfg8vR
	 tbwEll6bymkHJ9qZPRYFR31H+NPwGhWuOuWY90ZgQ3SHtqou0m9gIR2MrPxLul+qeF
	 Spk1J3v5LoZwQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 82BAA82126;
	Fri, 18 Dec 2026 14:19:25 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id BA4471A6
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AC7A160833
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id akp67qoGYrWM for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 13:56:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E581C606F3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=46.4.11.11
X-Greylist: delayed 1591 seconds by postgrey-1.37 at util1.osuosl.org;
 Fri, 18 Dec 2026 13:56:08 UTC
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=phrozen.org
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=46.4.11.11;
 helo=nbd.name; envelope-from=john@phrozen.org; receiver=<UNKNOWN> 
Received: from nbd.name (nbd.name [46.4.11.11])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E581C606F3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:08 +0000 (UTC)
Received: from [2a04:4540:1403:8cfc:d688:c316:b1ca:69e2] (helo=bertha10..)
 by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (Exim 4.96) (envelope-from <john@phrozen.org>) id 1xeY1J-00ASNf-2W;
 Fri, 18 Dec 2026 14:29:13 +0100
From: John Crispin <john@phrozen.org>
To: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>,
 Vignesh R <vigneshr@ti.com>
Cc: Adam Ford <aford173@gmail.com>, Alexey Charkov <alchark@flipper.net>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>,
 Andre Przywara <andre.przywara@arm.com>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Anton Ivanov <anton@binarly.io>, Aristo Chen <aristo.chen@canonical.com>,
 Billy Tsai <billy_tsai@aspeedtech.com>,
 Carlo Caione <ccaione@baylibre.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Charles Perry <charles.perry@microchip.com>,
 Chen Huei Lok <chen.huei.lok@altera.com>,
 Daniel Golle <daniel@makrotopia.org>,
 David Lechner <dlechner@baylibre.com>,
 Felix Moessbauer <felix.moessbauer@siemens.com>,
 Guodong Xu <guodong@riscstar.com>, Heiko Schocher <hs@nabladev.com>,
 Honbo He <hehongbo918@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Johan Jonker <jbx6244@gmail.com>,
 Josef Schlehofer <pepe.schlehofer@gmail.com>,
 Junhui Liu <junhui.liu@pigmoral.tech>,
 Leo Yu-Chi Liang <leo.liang@sifive.com>, Linus Walleij <linusw@kernel.org>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Marek Vasut <marex@nabladev.com>, Michael Srba <Michael.Srba@seznam.cz>,
 Michal Simek <michal.simek@amd.com>,
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
 Patrice Chotard <patrice.chotard@foss.st.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Rayagonda Kokatanur <rayagonda.kokatanur@broadcom.com>,
 Ryan Chen <ryan_chen@aspeedtech.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>,
 Tomas Paukrt <tomaspaukrt@email.cz>, u-boot@lists.u-boot-project.org,
 Yao Zi <me@ziyao.cc>, Yixun Lan <dlan@kernel.org>,
 Zhuxu Ran <zhuxu_ran@zohomail.com>
Subject: [PATCH 11/16] mtd: spi-nor: eon: add the EN25QX128A
Date: Fri, 18 Dec 2026 14:28:54 +0100
Message-Id: <20261218132859.1113365-12-john@phrozen.org>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218132859.1113365-1-john@phrozen.org>
References: <20261218132859.1113365-1-john@phrozen.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 18 Dec 2026 14:19:24 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The EN25QX128A is a 16 MiB flash with the JEDEC id 1c 71 18. It has
64 KiB blocks and supports the 4 KiB sector erase (opcode 0x20).

The Grandstream HT813 uses this flash.

Signed-off-by: John Crispin <john@phrozen.org>
---
 drivers/mtd/spi/eon.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mtd/spi/eon.c b/drivers/mtd/spi/eon.c
index 6690ba2a1da..541635183c3 100644
--- a/drivers/mtd/spi/eon.c
+++ b/drivers/mtd/spi/eon.c
@@ -14,6 +14,7 @@ static const struct flash_info eon_nor_parts[] = {
 	{ INFO("en25q64",    0x1c3017, 0, 64 * 1024,  128, SECT_4K) },
 	{ INFO("en25q128b",  0x1c3018, 0, 64 * 1024,  256, 0) },
 	{ INFO("en25qh128",  0x1c7018, 0, 64 * 1024,  256, 0) },
+	{ INFO("en25qx128a", 0x1c7118, 0, 64 * 1024,  256, SECT_4K) },
 	{ INFO("en25s64",    0x1c3817, 0, 64 * 1024,  128, SECT_4K) },
 };
 
-- 
2.34.1

