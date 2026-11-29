Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54590606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 07:17:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pzAemMYP;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Tk/93Hjw
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E094F80BF0;
	Mon, 30 Nov 2026 07:17:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MFYCWPtzrP0E; Mon, 30 Nov 2026 07:17:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8EB6E80BD6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796023066;
	b=ohJ5kItBMO01w9nmSy5aaadAzoQyAgXoW1fIZEHWpK2kh7Ei78mfJLGYEG3jaSKLIEnO
	 LTcici95zP2DldSQmpv6nRIxBqE/K5BsxUWDHQM1+9H23ehJhwTKyGfwQ+pZ3ZmBCOKET
	 Wf56iq1KKG6elveyynUtxUIoJuFIrm+fErrroupI0lY0KKI5egmrI1SKjyU3qoK66d+iU
	 8/vKUByjQbMc2jhfcXRqu16xr3caau20UGm0L8sIMGbq8ffIGwnb4JVMVT685HbHJW3yz
	 7x/mq8fJ+x8htPaIpexmLdzVkmafoV3rSPYPKXArJ0PtNhqbgG4fjpepKwe+Qm/BoqQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796023066;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:Received:X-QQ-mid:Message-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=f/zqoD+nVj9wSIve5v/A+EiIsURolLeyV/S86M47oNs=;
	b=IfvQiyIIYtYdyaIjSWZHGcCGZMhCNnbJ5Doaz2Mjbk9suIS5si67uTzAjpg8yDWdnoKd
	 VWVX6DSXg7U48vgA9fq8U/+/BS53lgYPCfAiAGRg1Wu84yU81x+h8GQXMBrOOUncH5YGV
	 RJ0zYj9SivDhxRYWpVXRq1DvejXtUoTWk1jo8jrdLuGqk9xJzaFTLlfeNLnDkrahhDPWU
	 aF6uJAjxZmA5gXoXOsuTe1At4m/hhiyN7sRqlyDpUhPnOH+L3HSM3eaIlWK9hHwC/nPnN
	 LqbGIPw4xF0ClYvHA6ATvQjwoP5tGv39CVa0MRODpiMojOwtbPGp6m46GYhIEAYQorQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="Tk/93Hjw";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796023066;
	bh=f/zqoD+nVj9wSIve5v/A+EiIsURolLeyV/S86M47oNs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pzAemMYP7+LcjKYeEbnEsIYH6YE4kldMPIB9wXkap0IFDrJ8QUzEzuhnqb6JgI9PC
	 9zpZ4010pqVu63jYq1wRiR/tMQsX3BPcQSJY6SR5969DYAp2gZJcTlgxP+sx5C1A3p
	 OWTJkDO0vCngv4JTfUOCQePxTIZ2wcRf5lpqPEmEQHXxSI+isMTvimOeERiS2DS225
	 9bFuAnlwWtpxotlJ/gB6/RI5Qmp+aOpCQIeiZqVf5CfjVDZi39sA0PFDJ+uCsLWGzs
	 azLuC/JbC1ab015A8fh5aZPXscWt/0pWfjzovmmoPQS1gOWUkA5UnUm+i5eUVghFkr
	 GdRf+z5LDMk9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8EB6E80BD6;
	Mon, 30 Nov 2026 07:17:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 348D23D9
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 07:15:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 261CC80C50
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 07:15:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kyw5mok0W3n2 for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 07:15:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8148680AD3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=162.62.57.210
X-Greylist: delayed 67 seconds by postgrey-1.37 at util1.osuosl.org;
 Sun, 29 Nov 2026 07:15:10 UTC
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256
 header.s=s201512 header.b=Tk/93Hjw
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=162.62.57.210;
 helo=out162-62-57-210.mail.qq.com; envelope-from=daabu@qq.com;
 receiver=<UNKNOWN> 
Received: from out162-62-57-210.mail.qq.com (out162-62-57-210.mail.qq.com
 [162.62.57.210])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8148680AD3
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 07:15:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1795936505; bh=f/zqoD+nVj9wSIve5v/A+EiIsURolLeyV/S86M47oNs=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Tk/93HjwIiCZOk8pPDH2fGXoHf9yxrmTjPYbXfuvkZdi9ixppWchtK728K5RZcgiH
 pWbREOcJZoNzPnwZ90oY7dKo0OEMtdc4zyQGMhmWOztmPCn9h3L8Hb3rXqmLMxMUmP
 VE1S0tq6g5gasmMBo27kO8rHsofKx0LnGSW/KAek=
Received: from radxa-dragon-q8b.lan ([2409:8a7c:822e:e151:387e:72f8:fd6d:7686])
 by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
 id 373138CF; Sun, 29 Nov 2026 15:13:51 +0800
X-QQ-mid: xmsmtpt1795936433tc2xmla4m
Message-ID: <tencent_863789CE005B16B6492F386CC282159A3105@qq.com>
X-QQ-XMAILINFO: MqswyhUqVe0C+0Bxd74C9ZTEWS+OoJt0EfAbGYwXNuM0WQhSoB7etbE8Se+nVK
 rhk0S56FB5zGQ1nHtb68g93OEWREZCqnED4YfjDxw6DysYTAf0yylEqbYZr2zttrB/sgjGkvx2Dj
 e7Xd7fhGcxoz+7hdqgCtF+t493yvaYSsjEuAEWdKSOF7YtH8zgvQupMi9cWp3JvNkbVv1+tj2NJp
 PA2sZVQIejeISrpTiVZlGhlQRKgvfQnud5CFY8SkNL7yMFbWOsUP9lgmHfC9+gZpbBP9WGJLfG/w
 I+SvJEchM/IFH8zPgcLHovH5b0MKT2rMum+lXheO6bzFY/PXoCiTwNnpNfvr5OPaZfat7QOEkY0b
 bPDXfA8zcrNfZbHMkayc6lOqnpye9k8NVi5YJHtz8aIDQts82HCtn87jKRA8QbtUxKCrAxm5wkAs
 eeJ+8w9mfw+EAbRcwmKOK7svytTd5OLKXR+W48atwqb38TMxclUipAscIpemc8G46v0BiJvai9bI
 awRs0t/O32Wzwx/+b0MVs/mGXdOT3o6f7Xj61O2ikpcvO8LN4Sj8ImEQ35HKBehjK1lk7LAi4VH8
 xJuYIlsmXcvPFSaEuWgA3kVBlg8cQIcdTHlwv+MvnTJh82EP9631fwxGeKxQSV903VymWPFoQ+UR
 CnHNHEjmOhWczyDLYDg8egbzh3Rcg9eyyjASVvba/+rlgX3dCIij9E5XvexObVAjzY0GMRIobDu7
 cpPw3vpYjXfiSJu4zYeF6z0Y5DxTakMh496qk4Mkcx6NH7B/SaKVAF1FdNoRpUSeEpxE+2IL8wYk
 7RcGllQ6SZyibtO1Tnka4Mm4O2tBH6e9mjIwksBj7LCjX5EsSU6bkCGXpVDRkPqVuLv7BnMSwxGG
 cFOX3BX9Q0X3yDuyoS5ZWBZtMiy0G4eH+2RajcCI55h6xrGoNyhkjKYGf5QtgzN1HmsQvqLOVRWU
 Q1QwjKyfbV4ibd047SSNboiUQl99raK2+8Ee0J4zRdwVqdBWoqNJ1uhQSjicmNOckbpIXbl3UeVL
 c/hHC78LjW6R0H3x6b
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Abduwaris Nurmemet <daabu@qq.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Quentin Schulz <u-boot@0leil.net>, Kever Yang <kever.yang@rock-chips.com>,
 Simon Glass <sjg@chromium.org>,
 Chiyuki Akatsuki <thesnowfield@sakurapi.org>
Subject: [PATCH 1/2] board: rockchip: add Sakura Pi RK3308B
Date: Sun, 29 Nov 2026 15:13:49 +0800
X-OQ-MSGID: <20261129071350.4839-2-daabu@qq.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129071350.4839-1-daabu@qq.com>
References: <20261129071350.4839-1-daabu@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 07:17:35 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HELO_STATIC_HOST,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNWANTED_LANGUAGE_BODY,UPPERCASE_50_75,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chiyuki Akatsuki <thesnowfield@sakurapi.org>

Add a defconfig for the Sakura Pi RK3308B (RK3308B, 512 MiB, eMMC and
SD card, AP6255 WiFi/BT). It reuses the EVB RK3308 target with the
board's UART2 debug console at 1500000 baud.

Originally written for U-Boot v2025.04; refreshed for v2026.10 by
Abduwaris Nurmemet (CONFIG_SYS_RELOC_GD_ENV_ADDR was renamed to
CONFIG_ENV_RELOC_GD_ENV_ADDR).

Signed-off-by: Chiyuki Akatsuki <thesnowfield@sakurapi.org>
Signed-off-by: Abduwaris Nurmemet <daabu@qq.com>
---
 configs/sakurapi_rk3308b_defconfig | 72 ++++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 configs/sakurapi_rk3308b_defconfig

diff --git a/configs/sakurapi_rk3308b_defconfig b/configs/sakurapi_rk3308b_defconfig
new file mode 100644
index 0000000..339391c
--- /dev/null
+++ b/configs/sakurapi_rk3308b_defconfig
@@ -0,0 +1,72 @@
+CONFIG_ARM=y
+CONFIG_SKIP_LOWLEVEL_INIT=y
+CONFIG_COUNTER_FREQUENCY=24000000
+CONFIG_ARCH_ROCKCHIP=y
+CONFIG_DEFAULT_DEVICE_TREE="rockchip/rk3308-sakurapi-rk3308b"
+CONFIG_DM_RESET=y
+CONFIG_ROCKCHIP_RK3308=y
+CONFIG_TARGET_EVB_RK3308=y
+CONFIG_DEBUG_UART_BASE=0xFF0C0000
+CONFIG_DEBUG_UART_CLOCK=24000000
+# CONFIG_DEBUG_UART_BOARD_INIT is not set
+CONFIG_SYS_LOAD_ADDR=0x800800
+CONFIG_DEBUG_UART=y
+CONFIG_ANDROID_BOOT_IMAGE=y
+CONFIG_FIT=y
+CONFIG_FIT_VERBOSE=y
+CONFIG_DEFAULT_FDT_FILE="rockchip/rk3308-sakurapi-rk3308b.dtb"
+# CONFIG_DISPLAY_CPUINFO is not set
+CONFIG_SPL_MAX_SIZE=0x40000
+CONFIG_SPL_PAD_TO=0x7f8000
+# CONFIG_SPL_RAW_IMAGE_SUPPORT is not set
+CONFIG_CMD_GPIO=y
+CONFIG_CMD_GPT=y
+CONFIG_CMD_MMC=y
+CONFIG_CMD_USB=y
+CONFIG_CMD_ROCKUSB=y
+CONFIG_CMD_USB_MASS_STORAGE=y
+CONFIG_CMD_RNG=y
+CONFIG_CMD_KASLRSEED=y
+CONFIG_CMD_REGULATOR=y
+CONFIG_SPL_OF_CONTROL=y
+CONFIG_OF_LIVE=y
+CONFIG_OF_SPL_REMOVE_PROPS="clock-names interrupt-parent assigned-clocks assigned-clock-rates assigned-clock-parents"
+CONFIG_ENV_RELOC_GD_ENV_ADDR=y
+CONFIG_REGMAP=y
+CONFIG_SYSCON=y
+CONFIG_CLK=y
+# CONFIG_USB_FUNCTION_FASTBOOT is not set
+CONFIG_ROCKCHIP_GPIO=y
+CONFIG_SYS_I2C_ROCKCHIP=y
+CONFIG_LED=y
+CONFIG_LED_GPIO=y
+CONFIG_ROCKCHIP_IODOMAIN=y
+CONFIG_SUPPORT_EMMC_RPMB=y
+CONFIG_MMC_DW=y
+CONFIG_MMC_DW_ROCKCHIP=y
+CONFIG_PHY_REALTEK=y
+CONFIG_DM_MDIO=y
+CONFIG_DM_ETH_PHY=y
+CONFIG_ETH_DESIGNWARE=y
+CONFIG_GMAC_ROCKCHIP=y
+CONFIG_PHY_ROCKCHIP_INNO_USB2=y
+CONFIG_PINCTRL=y
+CONFIG_REGULATOR_PWM=y
+CONFIG_DM_REGULATOR_FIXED=y
+CONFIG_PWM_ROCKCHIP=y
+CONFIG_RAM=y
+CONFIG_BAUDRATE=1500000
+CONFIG_DEBUG_UART_SHIFT=2
+CONFIG_SYS_NS16550_MEM32=y
+CONFIG_SYSINFO=y
+CONFIG_SYSRESET=y
+CONFIG_USB=y
+CONFIG_DM_USB_GADGET=y
+CONFIG_USB_EHCI_HCD=y
+CONFIG_USB_EHCI_GENERIC=y
+CONFIG_USB_GADGET=y
+CONFIG_USB_GADGET_DWC2_OTG=y
+CONFIG_USB_GADGET_DOWNLOAD=y
+CONFIG_USB_FUNCTION_ROCKUSB=y
+CONFIG_LZO=y
+CONFIG_ERRNO_STR=y
-- 
2.47.3

