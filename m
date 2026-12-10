Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DDD5606A680
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 02:28:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fT6oro38;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sp0bUaka
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E548840B82;
	Thu, 10 Dec 2026 02:28:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yWS6WYb-HNTn; Thu, 10 Dec 2026 02:28:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3757740B77
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796869730;
	b=lGpESKdghGg2GAFjHYB8CHcIAK6uFGrO+3TMuJoHluT4FCblNxXgtqfCSsdqxCixMvRN
	 6qVReyonZGRxRbpO47m8olQy9RiWCbgE7jS4m3cbTKhgGXcsl/3TkHDZBUFmKukChxXks
	 IDZtFFIc+m+ls4xw5C/OwhlfoKxnv+nZ1Cr3HJNqW5OhWmsDEu7SqqvUNFLrG6J/H0QyJ
	 FNyhVUNAZ7riK2Qb6ukriMrTNF8ijxPuHjRqVu3uF8ljE1NYqousvJ8oIy9seUcxUk95n
	 oUCRIPUdFpwodCgF6C6EmLtpFYkBIzlrA4psrsflc+d35SD0lI7tG1BmZkFOSP3gGoQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796869730;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=fKZKRgNRJzjJVEHDq9YLP8JcONRPwR+KkHQszga+u9Q=;
	b=kF51Coe+VhO3NB/apkcMBSQuaurYwzgyTSm3qldvQFALZr32DN69aQsiV+e+44CL2quT
	 qHt+2iHCDfmt2wuTZboJPWm9vZYX8r2HGAeW1zS5HUwdsVvpo8BnYtr2vPshnF/V65daS
	 A1aBrg9D0xlgYTETxI/NmXMYzEpYboO64+ji+tO/EzCNe6IFYMkoFymkvwCjT3DeAFh9P
	 d++2cTSHZlPaSxxG+GJR0oaSn+9PWtfoFzIuOyYSP0HY2JG6fSFIWcAdUAesox6TdTAHF
	 KxBcOS22bg2F9SGJxQ6bURVJ9+LYxC+6FSlDuZ7sx1EXoW2AqS4XZqght1eThIpvMog==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sp0bUaka;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796869730;
	bh=fKZKRgNRJzjJVEHDq9YLP8JcONRPwR+KkHQszga+u9Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fT6oro38JtkNcDBGr0NXVJWNmFYnQC4/BicPd+kGDuV/0Af8GG80NhHaVC71/Rx2Z
	 J1WVhjhoyiHmG55UhxTGPL3CeblN25I7Fgr9yDCCyNxNfYXFJatYJXl6GhOTW/DBYi
	 l/M36m8CNTPrI/xGCvzCtoTv/gABU6rPHT/PW/tWC/QHRuDyGqjL/lKKBuVZMuu0XO
	 rjdqBGVUVLp/abbuCtWOM+9slVDco8LPQBKeZKRW07yJl6kN7wIZYAnq18QSTZDESE
	 /711e0KHHgtTnu8vDbP7teOfUSdoGTdmbkZAnVu0xNRUcUM4+JiHoO53Esb7tVAWKU
	 q2HCNXI3iVYug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3757740B77;
	Thu, 10 Dec 2026 02:28:50 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3E99847C
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 02:28:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3026A40B8B
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 02:28:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 692OxqZvT5EU for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 02:28:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E37D040B92
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1334; helo=mail-dy1-x1334.google.com;
 envelope-from=weihong.guan@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=sp0bUaka
Received: from mail-dy1-x1334.google.com (mail-dy1-x1334.google.com
 [IPv6:2607:f8b0:4864:20::1334])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E37D040B92
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 02:28:46 +0000 (UTC)
Received: by mail-dy1-x1334.google.com with SMTP id
 5a478bee46e88-389b2887035so177179eec.1
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 18:28:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796869725; x=1797474525;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fKZKRgNRJzjJVEHDq9YLP8JcONRPwR+KkHQszga+u9Q=;
 b=sp0bUakaVBJfRyod5Evq1ubYv6FOT4d8oEug7t8y38wL5XHgban+suHpLN4zHXW83E
 u06mGSb/GghtPOPnHzQlqEkh2sXFvN+2ON0VzJpLUPqbnGRfqMbqS3j8Tqn0+G6AKV8S
 95sy/U6ZyT/XDIQq6csE2bM4aBIG/S04/1fRb8YNQmCX4lfK4H/VBZlA4ys+Yb/qa2py
 /uJKbkU0hB5wwt6+ed0Xl2RWDVcG3A2k9+OakIAUr3zorctf51HlTKrIativSWyY3hVF
 /HWkGadTvljEk7KTSaHbtFyMkgOvSPdBKjSZGXDsnKaw3TFyO4oMwq6db3E26W8o9ist
 H28Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796869725; x=1797474525;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=fKZKRgNRJzjJVEHDq9YLP8JcONRPwR+KkHQszga+u9Q=;
 b=FCEw7V3jAEwipBvit45ynG/Naa1oW/tFIE5P5fld6Svff+LMzzidh3mlQVQ6kbR1cX
 MLEcQrUMtKg8rZbgRIRfakOzeUz5iKNpnbRyDATmG7aK1ka1QCXMtQ27ZVgZiFY0TIlv
 ISG4T7boftbZcdmMM7O+P+FJTKI8oJt1P7R5gVTFij8Km6MMaTu7N3RNLriGrjPwA14h
 +8MR8/j47cKccoxI2dk9stijJiY8BEQVp8Qsq5L5JTSWqCBkFo8OxhrFGfQDX2HvMJ80
 dZFQwJsAqZZzj9L0PZps9PYVdMj1noQiD1aLxtO8zuwpkUMFZENuIBu9pNaUQPIqIzU8
 pmrw==
X-Forwarded-Encrypted: i=1;
 AL+hErFdn/X9mCod1qnClC5yie4RWAJxbvgXFLmiw8V/0eVlpi3XzjAsuaCYnogwGKmVcCPyOT7wGZY=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFt6N0m7WAVCxh897Q0F7iA2XpmCVQAygs+iruAa629bwfKs6yr
 YORz0yImrpSBoBwM+PCFzc6YqKxTzWsvIG0zQ3Ag9ZCNH0OHE8kKsD40L3l0+ZLW
X-Gm-Gg: AZFdTZeXeNqugYRd6QCbLGsEiRNFHQS0tVha6OFhPu6nQYSuLhYUc1129TdEIba1Wvx
 4e3PSCcYjWDo4GFBcb303ACfiTYoDw+qWFX3h7YWVFoCeFGOylsKmXjzgG0axhltWSrcJZL2z++
 iOI58i5PpEEcsT+ZJr3EF0D85E6MddOOawrkGnwf4GC2eEamTGmA7DvxS90rmwAcDKGMHkxO4CO
 0sloBXHTM80yehRqxTVc92ZIw3mZZmRdxQQ3CXIGOcYDiDXQlebwjyOuJ1WwtyjIoJGgOreJii8
 sjHJr8JBzixiTf8GmaRPEUZD6ZVkE0hJHHfs5kbgceE5Ykje5Auxz0T7U5rB/MlWUjpCjZJekEL
 h/z3yEutHwNrb2lsj1RuZhjx0jm6qHPUR3fdwd7ccJ2LHj2T5ryedihwnoRTLqYw3AKGqqcoHev
 Joo/V9pZxKDgZqVBt3Lot06K5S/LgoYBtl1AoaCwMZKCZA6uiwOcuNFiCIeQL6E4wP5NnS+o5mR
 bHyOtLmqeJZF2pzZMJmS+ggbyR8Lk87vEyFRxcFGxYRuW23KGMUG9eRDd14T9VTtiWXvzXdY8qr
 o2c9k0SPIputcSJjxGwcMLU5cSSchbO+bqwGjCgC48tMQ39JUc0hnsxR7VI8A3tZkFjEPe6ZncQ
 =
X-Received: by 2002:a05:7301:6406:b0:385:fa10:ee3d with SMTP id
 5a478bee46e88-389bc575578mr3849886eec.19.1796869725145; 
 Wed, 09 Dec 2026 18:28:45 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef98e94sm12111531eec.20.2026.12.09.18.28.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 18:28:44 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Bin Meng <bmeng.cn@gmail.com>, Quentin Schulz <u-boot@0leil.net>,
 Tom Rini <trini@konsulko.com>, Denis Mukhin <dmukhin@ford.com>,
 Oleg Kombarov <ok563595@gmail.com>, u-boot@lists.u-boot-project.org,
 Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH 1/2] nvme: pci: shut the controller down before the OS starts
Date: Thu, 10 Dec 2026 02:28:25 +0000
Message-ID: <20261210022826.1439274-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210022826.1439274-1-weihong.guan@gmail.com>
References: <20261210022826.1439274-1-weihong.guan@gmail.com>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PCI NVMe driver has no remove method, so the controller is handed
to the OS still enabled, its admin and I/O queues in U-Boot's memory.
apple_nvme already shuts its controller down in a remove run before the
OS starts (DM_FLAG_OS_PREPARE). Do the same for PCI: shut the
controller down (CC.SHN, then disable it) and turn bus mastering off.

It also matters when the PCIe port is powered off before the OS (the
next patch, for Rockchip): without it, the drive there (a MAXIO
MAP1202) logs an unsafe shutdown on every boot, and Linux takes 0.9 s
longer to bring it up.

Assisted-by: Claude:claude-opus-5.5
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
 drivers/nvme/nvme_pci.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/nvme/nvme_pci.c b/drivers/nvme/nvme_pci.c
index c24f8cf1..2f608b34 100644
--- a/drivers/nvme/nvme_pci.c
+++ b/drivers/nvme/nvme_pci.c
@@ -37,12 +37,24 @@ static int nvme_probe(struct udevice *udev)
 	return nvme_init(udev);
 }
 
+static int nvme_remove(struct udevice *udev)
+{
+	nvme_shutdown(udev);
+
+	/* Turn off bus-mastering */
+	dm_pci_clrset_config16(udev, PCI_COMMAND, PCI_COMMAND_MASTER, 0);
+
+	return 0;
+}
+
 U_BOOT_DRIVER(nvme) = {
 	.name	= "nvme",
 	.id	= UCLASS_NVME,
 	.bind	= nvme_bind,
 	.probe	= nvme_probe,
+	.remove	= nvme_remove,
 	.priv_auto	= sizeof(struct nvme_dev),
+	.flags	= DM_FLAG_OS_PREPARE,
 };
 
 struct pci_device_id nvme_supported[] = {
-- 
2.47.3

