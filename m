Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F31606A31F
	for <u-boot@archiver.kernel.org>; Sat,  2 Jan 2027 13:46:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QSPH+GTn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jnYjtnzO
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3B3FF605FA;
	Sat,  2 Jan 2027 13:46:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6nkr9nh8LnOd; Sat,  2 Jan 2027 13:46:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6E00B60600
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798897602;
	b=EItPDz2wnjDxS1nmLaiIFlPvECv0rjTTtsRlNkBYAKKD+KHUCaZLLsqXJnqr1vFdD3j/
	 POErN2RTK8f8w2qC7VlY4ziuXmcehX34DOk49GsiJQWrv5Xntx4QkLBakPDyHOdBvraAc
	 eRRLSThDq4jQA6lJB+DBn66ol1SIIvvs1xz5L5P0FefVy5HzXgfQZ11NTAoehk5BedSyR
	 nkQm/toQtMG7TMOPHHKV5TjGkdQQruznPfS+EUxGMrObGFSDPr/cIarJw+RfsZhRcHdc1
	 E+qSV6cjBmYGwF3eg83YfAHlktTbj3LkjUH086c9mgh5maHetpG4sISHWOmGJtVrXDg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798897602;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ziafOjbaL/9S0veYlPRxGH5uZ5fZVt5yAV0TwIzWxgU=;
	b=ETl0f25wPk6ywDJ7EDW9Ud/Ye90ug8uueTLZ/cnJsJmXd8Q1jl+D1ayr4dGUWwl/309S
	 ktqX6s0KP1Pwx+soTirAAzkpvtXWacVPWkY/w4Ib+5fxYzPJAQcXGhpFa7VZp28PxNQCR
	 RcV48x4KIGAoLVaIpkbTUVFyuzlxj6npoUgLuNnmv+kUKsT6QFu2a8r2loS08HMp7/EVu
	 s02PqqyZQJdFS1zUdWWVbgqKZU81+berE8R569MjUn+3vfTyFVSfa/4CdL2U1KJSaRjyq
	 LY6ln1HeVPPclunXfmtn79vHUqOs5at7BwlJFVyP21a+mmnCoqlDHOKHEDxz2EGQinw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798897602;
	bh=ziafOjbaL/9S0veYlPRxGH5uZ5fZVt5yAV0TwIzWxgU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QSPH+GTnoqZ81mIborfY4wHKSEmCrl/j+hCkdicHnPSui8leCig2Bqk0h0GuHdpfL
	 rkO4o+gLok3CF7qt6NUZNk9ooikqMkwrVZqSdn6HCbniFC2wMY4OaVHXR/hN395xR3
	 kxqL95c8a1hFFczN592j3Tr1WEqdOIPWF9nAWTjgcWTkmtBXUQm5cPhl5w6y5smSUl
	 Tpt6Ny13ybIv4fG3pnAUl07PxgNwnW+8WOaE6RLIMNQXonde9+ZfH97JEFPc6uEHTj
	 y0lZ4FU7sIqBCLx5kkqNvgVbUviaIUk7jJpDLxOxac7jQ+ILhxH2AdabINxPezx3Qz
	 VnKXUUe32uA/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6E00B60600;
	Sat,  2 Jan 2027 13:46:42 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 917AB2DC
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 10:01:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 774E4406C9
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 10:01:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0xf4DOl2G2BG for <u-boot@lists.u-boot-project.org>;
 Sat,  2 Jan 2027 10:01:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7CA16406BA
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=sinyavin@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=jnYjtnzO
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7CA16406BA
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 10:01:06 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so83848925e9.1
 for <u-boot@lists.u-boot-project.org>; Sat, 02 Jan 2027 02:01:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798884065; x=1799488865;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ziafOjbaL/9S0veYlPRxGH5uZ5fZVt5yAV0TwIzWxgU=;
 b=jnYjtnzOoHAWFqyJCjb44MHvQrHDkrqZGmc7FeuWF1qwuJdch/yjTl40J2kGB29wSb
 Az0t++lW6waRY8wELTo0zBKrnqQK261u1RUtuLexou8ZADsr6rLYsSwn67hVjeys7lvA
 rPjeEekBowfuGWvA8ualFqikOZWVPX171OGAaL9CTHQUSTysyt+9iNQ3CFYQQGwcTdQ5
 oQWS+YZUkPpJ6pmQ+FltnnlgFYgSQkkBQ/hk2wzDDrSmOah/vmE0hBzyosay+kw7OIDw
 7lE1BX49RQ9G+V86i7xc4oloKehORChE6frtlR42xVCrsASakGWvZYuhz+bWUSyR4pNZ
 cxGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798884065; x=1799488865;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ziafOjbaL/9S0veYlPRxGH5uZ5fZVt5yAV0TwIzWxgU=;
 b=BAM24W6XNOMMd3hTd4596hL1srk5ngosqZbR5r+/4RHWVUDuNaW75ORHAkVhGYqh8N
 cgeW9SzBSDH6XT5dxWtLt6AmBOJSBAhLwQoxd5NPh0cIBzKdKh80yq7Q8y8eAlEqz1YM
 13q9w+GCFo9ZUYCEmwUUa5F9LpkXsyqBLzizUr8ZqQHFQXRSGMibS+f074x57oe248dt
 vb7Q4CTKigc/Rs22kgE3mnEymro1C58CaevY2SkNT3Cv7ksQf8Bf71JGkYhPhe+YRQGx
 CntdsKYTCATTAgt4VtK0TK9rUnzREoduLFfP792p2LBWbcNFOIOgN6ryKwkzSzaiuSRF
 kiYw==
X-Gm-Message-State: AB4q+uFTro0tr9xjA4++jWaiSx6l+GdzAwto2TZvp9tUMRYOR849y7Pw
 tIYSoz/Ne9T7J22LPO9U9zrra3bscmRNKNfWll+CJ9wcnBoah6EPtFnt
X-Gm-Gg: AZFdTZcDD83t9NyPySBZgF7N1bkUs++0PZtovKxeqNXPPpX6atWrZ9qollmexxzBn/I
 Wa3t6Z1y0Iky2yZoeQUAhYdK855xqMxk3aCj+Pgq0uJhxfI09JL2M7gqhtMXvy2Vp8yK7LY0+3y
 vkhoJQ/MYxCLaB/6pHCZN7Vfvu+E9L4u2iQ3qIiqWLMRWhUeib8GNl4Shjv6fjOuTp0PdCB4dJX
 clcC64xQ1gBAcIKgH9D+WMDmhWWsq8qy8bFX6Jxs9psc1snK3mRZ6Tzni3i5P10o5Vmo/pHDkRz
 SUw19+N8D/N36eZKKZuVeRW/+dwkho0m5xbL7O4M7QY6JQRtHsuvfhl6obMc9Kr1MZjXYyOmBRD
 pARETvf+xoAnWN517xkxz7yTTL7LEtZLfWtvEMQSEUEQMMSNUzpdRiAtL1BeQrbclxtSwDHLdPm
 c2p24a8vcZ6Ij+qwVCgc5knw/tea9u9mMIzS73Ak/ARd6J9rZk6QVeo2Ns+tyrvEV1IwVn+B+mo
 gcOjJXLD0KKuiByuwK6WaJJMUWiXUD3Eq59qzRsBTe3/Tkov4IyBUu3i+sChQ/Gmdh5oQeFWsxq
 MMe2J8b9EOdp5PYWPSKQsT0mpXpGsZ6XMDqKtCIm2eBjk6Ip6Db11Xn0iHb8b/HNkByMU+rmo3Y
 lQfF5Xw==
X-Received: by 2002:a05:600c:34d6:b0:4bd:cc46:866b with SMTP id
 5b1f17b1804b1-4bdcf896c32mr534444795e9.12.1798884064919; 
 Sat, 02 Jan 2027 02:01:04 -0800 (PST)
Received: from localhost (83-131-181-150.adsl.net.t-com.hr. [83.131.181.150])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efef94c775sm78816104f8f.31.2027.01.02.02.01.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 02:01:04 -0800 (PST)
From: Dmitry Sinyavin <sinyavin@gmail.com>
To: Marouene Boubakri <marouene.boubakri@oss.nxp.com>
Cc: u-boot@lists.u-boot-project.org, Leo Liang <leo.liang@sifive.com>,
 Tim Ouyang <tim609@andestech.com>, Tom Rini <trini@konsulko.com>,
 Yao Zi <me@ziyao.cc>, Raymond Mao <raymondmaoca@gmail.com>,
 Conor Dooley <conor@kernel.org>
Subject: Re: [PATCH v6 1/2] riscv: add OpenHW Group CVA6 APU on Digilent
 Genesys 2 board support
Date: Sat,  2 Jan 2027 11:01:03 +0100
Message-ID: <20270102100103.777107-1-sinyavin@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223112202.1060590-2-marouene.boubakri@oss.nxp.com>
References: <20261223112202.1060590-1-marouene.boubakri@oss.nxp.com>
 <20261223112202.1060590-2-marouene.boubakri@oss.nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 13:46:41 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Marouene,

I tested v6 on a Digilent Genesys 2. With the cv32a6 SPL defconfig,
extlinux booted Linux 6.19.6 from SD to PID 1. I found a problem
when loading a DTB manually at the default RV32 address.

Both the boot ROM DT and cv32a6-genesys2.dts describe 128 MiB of RAM.
bdinfo shows a single bank at 0x80000000-0x87ffffff, but fdt_addr_r
defaults to 0x8c000000.

I copied u-boot.dtb from the plain cv32a6 build to /test.dtb on the
second partition of the SD card. After interrupting autoboot, I got
the following results with the default environment.

=> load mmc 0:2 85e00000 /test.dtb
7625 bytes read in 85 ms (86.9 KiB/s)
=> load mmc 0:2 ${fdt_addr_r} /test.dtb
** Reading file would overwrite reserved memory **
Failed to load '/test.dtb'

fatload fails the same way. Loading the same file at scriptaddr,
pxefile_addr_r, ramdisk_addr_r or kernel_comp_addr_r also fails
the LMB check.

The extlinux path uses fs_read(), which skips that check. Also,
kernel_comp_addr_r is 0x88000000, exactly gd->ram_top. The check
for dest > gd->ram_top in booti accepts that address. On this
bitstream I could read and write DDR at 0x88000000 and 0x8c000000.

Would you consider folding the RV32 layout below into the next
revision? It keeps kernel_addr_r at 0x84000000. Once U-Boot has
relocated, booti can decompress at 0x80400000, copy the Image back
to kernel_addr_r and then move it to its final address, 0x80400000.

With kernel_comp_size set to 3 MiB, booti allows up to 30 MiB of
output. That leaves room for the fw_payload DT at 0x82200000 and
24 MiB for an initrd below kernel_addr_r. My Image.gz was about
2 MiB and expanded to 20.5 MiB.

With the change below, the same command on the SPL build succeeded.

=> load mmc 0:2 ${fdt_addr_r} /test.dtb
7625 bytes read in 85 ms (86.9 KiB/s)

With both RV32 defconfigs, load and fatload succeeded and the DTB
CRC32 matched the control read.
I booted Linux via extlinux with SPL from SD and with fw_payload
loaded over JTAG. In a separate booti test with a small external
initrd, Linux ran its /init as PID 1.

I used OpenSBI v1.10 and the prebuilt CVA6 v5.3.0 bitstream
ariane_xilinx_cv32a6_imac_sv32.bit. It supports C, so RV32IMA
without C remains untested. For the RV32 board tests I used
riscv32-linux-gcc 14.2.0 with the rv32im/ilp32 libgcc from GCC 15.2.0.

diff --git a/include/configs/openhwgroup_cva6_genesys2.h b/include/configs/openhwgroup_cva6_genesys2.h
index cbeda7e..4fae155 100644
--- a/include/configs/openhwgroup_cva6_genesys2.h
+++ b/include/configs/openhwgroup_cva6_genesys2.h
@@ -13,6 +13,22 @@
 #define CFG_SYS_SDRAM_BASE		0x80000000
 
 /* Environment options */
+#ifdef CONFIG_ARCH_RV32I
+/*
+ * The RV32 DT describes 128 MiB. After relocation, reuse the kernel's
+ * final address as booti scratch space. At 10 times kernel_comp_size,
+ * the output ends just below the FDT passed by fw_payload at 0x82200000.
+ * Leave 24 MiB for the ramdisk below kernel_addr_r.
+ */
+#define CFG_EXTRA_ENV_SETTINGS \
+	"kernel_addr_r=0x84000000\0" \
+	"kernel_comp_addr_r=0x80400000\0" \
+	"kernel_comp_size=0x300000\0" \
+	"fdt_addr_r=0x82400000\0" \
+	"scriptaddr=0x82500000\0" \
+	"pxefile_addr_r=0x82600000\0" \
+	"ramdisk_addr_r=0x82800000\0"
+#else
 #define CFG_EXTRA_ENV_SETTINGS \
 	"kernel_addr_r=0x84000000\0" \
 	"kernel_comp_addr_r=0x88000000\0" \
@@ -21,5 +37,6 @@
 	"scriptaddr=0x8c100000\0" \
 	"pxefile_addr_r=0x8c200000\0" \
 	"ramdisk_addr_r=0x8c300000\0"
+#endif
 
 #endif /* __OPENHWGROUP_CVA6_GENESYS2_H */
