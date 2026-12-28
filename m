Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 062E4606A683
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 19:49:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pU8LWbeM;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=sqlXRJh+
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B82CF80AAA;
	Mon, 28 Dec 2026 19:49:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Dvz2khHG9T5g; Mon, 28 Dec 2026 19:49:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 94969809C0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798487349;
	b=MoZBpLW4PQNDr2Nw8aVdZBNB3G10qzx7eZvew3vA6XYS9WyWNhe7ObfJaeUhZ7vy4L+M
	 TiXMKS7HQIp648S4RZsd8nxAOX+f8rz2ZrgFRqO7h6tNc5H31RO3cGBBm1bt3PqHm0mjE
	 J9AEtjiZnZsUnhWGXtwZ6TXKbC5GaCSsHKoFIGXOCyT3EH4PY3FUHSwfSI3lZZ5IHgb6s
	 w7tL9dQaGUb37v125eJ+jiWVJF1jwf/79+Pff43AlUlfxVvjAjQsbfgQLBBfyZNrCWOAd
	 ikRx1RcczI/19uAFN/fgtsz1L1xn6A5KXnvEwwdJeXr84Z4PyEQuV33qxfSSy+FysHQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798487349;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:DKIM-Signature:X-UI-Sender-Class:
	 Received:Date:From:To:Subject:User-Agent:In-Reply-To:References:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Provags-ID:UI-OutboundReport:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=qJyFCqBw0ziQEvK6N54oxi7a/LwfSu7A8Ye/g86XEV8=;
	b=Eoie2lYDe2zpjLXlIu2LSfPFos2JAEtP0uh5kSZ3+We6WcbAO6q6YEhfJbZxy00oKkVW
	 K2/edvpQh3UqxhFOJsVeLm8dNi54ReThhbsJiJAiLrp4swhnxzctcg9pjb2IKvItHXoby
	 ehqREK/CUI8PojI72lQjmml9ES8U+XyUBFRxT3Yhk2cASRzcEUGZWd6txqkdkaGrmiBCq
	 SnVZ/0qPTYhJ3BdQLz4LXcwhwP1GrgRPjSJ1j9VsfvK4ThxBRv547Nlb9YgnjZItedSTn
	 hxNc/wnJD0GWZ2YC0dWLH3Dh97Rckt/4AGL0r45e4W6A7wBYNsozXWqVnkzwhbA3dzw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmx.de;
	dkim=pass header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=sqlXRJh+;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798487349;
	bh=qJyFCqBw0ziQEvK6N54oxi7a/LwfSu7A8Ye/g86XEV8=;
	h=Date:From:To:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pU8LWbeMTtL4qh4lk+r32j77chAb5jguF/+um3CIp38KmPESszMLqu4WgzlgWgpM8
	 7smH1hSFjM349WSTKK/NFsOfaspDQsUdtTDKXSW14moPwPUXONPTUJZUxgvTxzmZUV
	 PuayEFKbSAkwKVy+WLB8E1L8B6ObSHcH2wlhnZUkPq6mogZo9SwggQ0b2WA+F03HEu
	 kUpxExAH8olZ52tI0UlJDmnrFYOwpMQNgDgZLXu326te8YP/YwkpE0N7k0JAPkj6Pr
	 M1mGI7fRGQvyL441brHWUxaPHYucjf6i4hZD1f5EEmaWr6otGr+lZE4EEzDDvUhkWZ
	 P8r/eg5Mp0W6A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 94969809C0;
	Mon, 28 Dec 2026 19:49:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B37E13D9
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 19:49:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 996EA80A84
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 19:49:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pOh4637yPuaa for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 19:49:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CB29B808D3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=212.227.17.21
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.21;
 helo=mout.gmx.net; envelope-from=xypron.glpk@gmx.de; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256
 header.s=s31663417 header.b=sqlXRJh+
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CB29B808D3
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 19:49:05 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1798487343; mf=PHh5cHJvbi5nbHBrQGdteC5kZT4=;
 rt=PHUtYm9vdEBsaXN0cy51LWJvb3QtcHJvamVjdC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:JpbXk0rbRfYGYUi1ESJfUa+vqHGR
 mEgXZqi4IQ/igJ0bxI371cm2H0h48pHSJQBIjEoyW9LNYPw5rsbHV/5O2Q05BxHtpiOlwpB5Szl
 PeVRVXAD8SAGn+H6aoHYQIsGKUtYvjrM7hS0deEHX9sHxnFvHYr8Eh9Le4JJ4SBbSNsWnaX7Qqs
 TmnomH8YhjVdAmx2N/pyqENroezrZBB8O0bQkB5MxwcLQ9v6gkzWARSM7zsOrGBDFr3ibzTYNh1
 /8q3iCEVeXVe67vv5JsJp9sGl0YU3FdC71LX9cwjqmSY9bmfOZT4xWV9QmbAWOAAejipA1P5UTa
 P4U7Iujh6Ia08A==;
Message-Instance: m=1; h=sha256: dD50XFRaWeu1726nDBuCo0Y/BXTTJb01mXlHuhHlKiM=:
 vV4KzkPxLI2MKjUt0lmduZgMEbgmg/ac5QqzUcEzHro=, sha512:
 MzxlPSOqWE4NdOjZ4WAtbqjeyugz5wFEWsltavPf7PpfZSdPuHV/DbItEuIdyhBWYE8x77X2F2E1vxnOm+NfUQ==:
 GdweotOKG1JdIeSpD4kZ754isiT5IZN1zmsNJo5HVLE6Y51Q9X6FMws1S/yidbOpOd/xwKlueOLEJShi39hHvQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1798487334; x=1799092134; i=xypron.glpk@gmx.de;
 bh=qJyFCqBw0ziQEvK6N54oxi7a/LwfSu7A8Ye/g86XEV8=;
 h=X-UI-Sender-Class:Date:From:To:Subject:In-Reply-To:References:
 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=sqlXRJh+0QlR2v5m5WubVmpOPoiKnNsMavaB9lKJL+YN7SdoALEqUArNDWz2CDJC
 GtjPYQGLbSftZD3Xa/vF/P+CIDx6gl2igJnAbd7NwFNntpNAjwoo2SJ+ZEuYYGUVe
 Pl3oah+2j0VY0+nuKaJVpcGDykGCAvB8xKiCEovP3ZBgwI5wJkC0nRb6QPU+/PM7f
 gjKeHcF+zD12s6p0Rz8P2QNOqkM/s9laGvozR+lg0D35cXK/cz+YfL9uShWWWIglM
 d2Xqb/pktw8DA6nJ8C1736woH2G9cnvf8Wl6FGcu3PQyHZFRYGVrThheu8O0veNu4
 SppMSCIXAmhkbxq+5g==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1M3UV8-1xhikR2Uq2-00AFK5; Mon, 28
 Dec 2026 20:48:54 +0100
Date: Mon, 28 Dec 2026 20:48:44 +0100
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
To: Daniel Golle <daniel@makrotopia.org>, Tom Rini <trini@konsulko.com>,
 Sam Shih <sam.shih@mediatek.com>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>,
 Michal Simek <michal.simek@amd.com>, Ye Li <ye.li@nxp.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Frieder Schrempf <frieder.schrempf@kontron.de>,
 Bradley Morgan <bradley.morgan@linux.dev>,
 Peter Robinson <pbrobinson@gmail.com>, Johan Jonker <jbx6244@gmail.com>,
 Alexey Charkov <alchark@flipper.net>, David Lechner <dlechner@baylibre.com>,
 Julien Stephan <jstephan@baylibre.com>,
 Mehmet Fide <mehmet.fide@screeningeagle.com>,
 Ludwig Nussel <ludwig.nussel@siemens.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Carlo Caione <ccaione@baylibre.com>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Aristo Chen <aristo.chen@canonical.com>,
 Jerome Forissier <jerome.forissier@arm.com>, u-boot@lists.u-boot-project.org, 
 openwrt-devel@lists.openwrt.org
Subject: Re: [PATCH v2 0/7] bootstd: Add a bootmeth for OpenWrt FIT images
User-Agent: Thunderbird for Android
In-Reply-To: <cover.1798086514.git.daniel@makrotopia.org>
References: <cover.1798086514.git.daniel@makrotopia.org>
Message-ID: <B6437066-48F4-4A14-BA42-91294753D653@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:/5gxdFU5r19Pp0wlc6HTDMLxDsmq+nGv+UtLvIHVCVa+AjVCsgP
 GBo0hgHiSqh/cjLRkEUuAZTlioGR21+mtyyQAPeY8SwWglX3ju9381fEqJ3s6AIcSC3hzBv
 m4EOeE7ufaxPhejc1J4dVvkBabTCgR+VFdmas4FDEzRoCCmoPdnn9NH5PhcmFoyf34YHxLU
 oWodLCTthvGt/4FRopXtg==
UI-OutboundReport: notjunk:1;M01:P0:OLFMaeb60xA=;AjwGp3WaSfBwb4RE6qQtHsuFxDX
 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
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 28=2E Dezember 2026 19:53:52 MEZ schrieb Daniel Golle <daniel@makrotopia=
=2Eorg>:
>OpenWrt firmware images are FITs written straight to a partition=2E The
>FIT holds the kernel, the devicetree and, for a regular image, the root
>filesystem as a loadable of type filesystem, which Linux maps from
>storage as /dev/fit0=2E So far OpenWrt boots them with board-specific
>scripts in the environment=2E
>
>This series adds a bootmeth formalizing and enhancing the OpenWrt boot
>convention=2E It is also the first user of imagemap, which was designed
>with this bootmeth in mind=2E It aims to add the framework and a minimal
>viable path to boot=2E
>
>It looks at the partitions of block devices, accepts those holding a
>FIT and boots one through bootm with an imagemap, so that only the FIT
>metadata and the images U-Boot needs are read=2E The only thing it
>changes on the kernel command line is the root device: root=3D/dev/fit0
>for a plain filesystem image, root=3D/dev/dm-0 for one using dm-verity,
>both with rootwait, and nothing for an image without a filesystem=2E

Hello Daniel,

OpenWRT is a major user of U-Boot and aligning it with upstream U-Boot is =
welcome=2E But I see a lack of information in this series=2E

The cover-letter should not only mention what is done but also why=2E

Could you, please, explain why OpenWRT cannot be booted with an existing b=
oot method and what the benefit of the new boot method will be=2E

Best regards

Heinrich


>---
>Changes since v1:
>
> - new patch 1 enables imagemap in sandbox64, sandbox_flattree,
>   sandbox_noinst, sandbox_spl and sandbox_vpl;
> - the bootmeth is enabled by default on sandbox, so that its tests run
>   in every sandbox build and not only in sandbox_defconfig;
> - the tests are checkpatch --strict clean, see below;
> - the commit message of the BPi-R3 patch states the growth in bytes=2E
>
>v1: https://lore=2Ekernel=2Eorg/u-boot/cover=2E1797638783=2Egit=2Edaniel@=
makrotopia=2Eorg/
>
>Answers to the questions Tom Rini asked on v1:
>
>checkpatch: v1 had no errors, but three warnings and 23 checks in
>test/boot/bootflow=2Ec, where it followed the code around it=2E All seven
>patches of v2 give "0 errors, 0 warnings, 0 checks" with the tree's
>=2Echeckpatch=2Econf, which sets --strict=2E
>
>CI passes, 60 jobs, with the optional sage-lab jobs not run:
>https://git=2Eu-boot-project=2Eorg/u-boot/contributors/dgolle/u-boot/-/pi=
pelines/2587
>
>Locally every patch builds for sandbox and sandbox_flattree and passes
>the OpenWrt and imagemap tests=2E All of test=2Epy on sandbox gives 1489
>passed and 224 skipped; 3 failures and 20 errors (test_efi_secboot,
>test_sandbox_opts, test_event_dump) are the same without the series and
>come from my host=2E The bootstd, bootm, imagemap and fit_verity tests,
>now with those of the bootmeth, pass on sandbox64 and sandbox_flattree=2E
>"make htmldocs" gives no warnings=2E
>
>Size: only the two BPi-R3 configurations grow=2E For
>mt7986a_bpir3_emmc, adding the options one at a time:
>
>                             text+data   u-boot=2Ebin
>  next                          422867       438192
>  + FIT                         459018       474344   +36152
>  + IMAGEMAP                    462894       478224    +3880
>  + BOOTMETH_OPENWRT            465640       480968    +2744
>  + FIT_VERITY                  468835       484160    +3192
>
>That is 45968 bytes in total, and the same for mt7986a_bpir3_sd
>(437952 to 483920)=2E Almost four fifths of it is FIT itself, which these
>configurations did not enable so far as they boot with extlinux=2E The
>bootmeth, imagemap and the dm-verity support together are 9816 bytes=2E
>Apart from the defconfigs the series adds a Kconfig symbol, which
>defaults to y on sandbox only, and one line in boot/Makefile depending
>on it=2E mt7981_rfb, mt7986_rfb, mt7988_rfb and qemu_arm64 come out with
>identical sizes before and after=2E
>
>Planned follow-up series:
>
> - bootdevs for MTD and UBI, so that images on raw NOR and NAND flash
>   and in UBI volumes are found by the same bootmeth through mtdblock
>   and ubiblock;
> - selection of the FIT configuration, including devicetree overlays,
>   which boards such as the BPi-R3 need to describe the storage they
>   booted from;
> - passing the install-uuid of the booted image to Linux in
>   /chosen/u-boot,fit-install-uuid, so that the kernel maps the root
>   filesystem from the very image U-Boot booted;
> - choosing between several images, for example production and
>   recovery, by a priority and role stored along with the install-uuid;
> - boot state kept across a reset, using pstore and the bootcount
>   uclass, so that an image which fails to come up is followed by the
>   next one;
> - autoboot on the BPi-R3 and support for further boards once the above
>   is in place=2E
>
>The install-uuid and everything building on it depend on the FIT
>specification defining where such per-installation metadata lives=2E That
>is under discussion in
>
>https://github=2Ecom/open-source-firmware/flat-image-tree/pull/44
>
>which supersedes the root-node property proposed earlier in
>
>https://github=2Ecom/open-source-firmware/flat-image-tree/pull/40
>
>The tests boot one image each, because sandbox runs out of entries in
>its ofnode registry on further boots in one test=2E The series "dm: core:
>ofnode: release flat trees after a boot attempt" addresses that; this
>series does not depend on it=2E
>
>On the real BPi-R3 hardware, setup to start from SD card with an
>OpenWrt initramfs image, "bootflow scan" finds the image, verifies the
>kernel, the ramdisk and the devicetree and boots into OpenWrt, with
>bootargs passed on unchanged=2E
>
>Signed-off-by: Daniel Golle <daniel@makrotopia=2Eorg>
>
>Daniel Golle (7):
>  configs: sandbox: enable imagemap in the other test builds
>  bootstd: openwrt: Add a bootmeth for OpenWrt FIT images
>  test: boot: Test finding OpenWrt images
>  bootstd: openwrt: Boot the FIT through imagemap
>  test: boot: Test booting OpenWrt images
>  doc: bootstd: Describe the OpenWrt bootmeth
>  configs: mediatek: enable the OpenWrt bootmeth on BPi-R3
>
> MAINTAINERS                          |   7 +
> arch/sandbox/dts/test=2Edts            |   8 +
> boot/Kconfig                         |  11 +
> boot/Makefile                        |   1 +
> boot/bootmeth_openwrt=2Ec              | 306 ++++++++++++++++++
> configs/mt7986a_bpir3_emmc_defconfig |   4 +
> configs/mt7986a_bpir3_sd_defconfig   |   4 +
> configs/sandbox64_defconfig          |   1 +
> configs/sandbox_flattree_defconfig   |   1 +
> configs/sandbox_noinst_defconfig     |   1 +
> configs/sandbox_spl_defconfig        |   1 +
> configs/sandbox_vpl_defconfig        |   1 +
> doc/develop/bootstd/index=2Erst        |   1 +
> doc/develop/bootstd/openwrt=2Erst      |  83 +++++
> doc/develop/bootstd/overview=2Erst     |   1 +
> doc/develop/imagemap=2Erst             |   5 +-
> test/boot/bootflow=2Ec                 | 450 +++++++++++++++++++++++++++
> test/py/tests/test_ut=2Epy             | 160 ++++++++++
> 18 files changed, 1043 insertions(+), 3 deletions(-)
> create mode 100644 boot/bootmeth_openwrt=2Ec
> create mode 100644 doc/develop/bootstd/openwrt=2Erst
>
>
>base-commit: 357b2ed9f1ea02f24cfc79d8af129b5103f35ee4

