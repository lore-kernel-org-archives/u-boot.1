Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E6B8606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 10:01:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vGZIdWAF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ao0t0dkM
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BF5794058B;
	Mon, 21 Dec 2026 10:01:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hYSCqeSj1l7F; Mon, 21 Dec 2026 10:01:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7F4D94057D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797847283;
	b=TttrhWZCaiYLX+gDOLzmBhgGcY8xxKILweRx92bYN2Rqhv0+8A/3JGWnFpa7C0SfpU8p
	 AGQxDSCj6ANm/JCWgrYYLvhsIhQm2i7skrY7jvtfvWS01KHx1T1xEIMWrLK1OK6/r42DJ
	 ATcwUNyV7T4NauNKzSCmuMbI88fwNMBaHkcoRc8iA9tijgekYh8qX2tZTkacDc8ie18To
	 9NXoc5H9oZ96/LhtrYtyOZtgNGDAZZPAcdXnmVr04q23YhZkxqmwVoUvbaZwdrsFQB/fe
	 tuyn+s7g89Nu6bIyKZxPRRp9eYE/k7mM31QgHPx0a5rlNzsjmEU5pvchc+URmQUaZLA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797847283;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=gnlyUIbPsco9g7rJuaJh8JYm6sljqYCSR1a0yYrUcW0=;
	b=lN+JyBDjIx7MIlkhReuQBY4CS9tAyrSNgmWWEm+mp8a9hkvFUyRiBlELWFg2XpFGIJ/Y
	 RRzJ99OeE6+cnuo9psf5Euvlm5s/smicaeSwoj48k+uH7uhMDuW9f7CpSEvXX7PlmLcUl
	 S+L31wVpNPEQjujEGxFl6qqUjHe2gwxSxRVWcsoq0a0RigTP52Ei5689avwptODAnZoqJ
	 Q1G2gMhyN/gcUHCAfHCsAyBhjhxXrG9h+JLYjt/rGg5g+kfGScdJbSnz/1dmVwfa7erSx
	 OFdhpQosibHTTvBsa6OMu5qRgK9fEGGpRHR3SO8if9bbn0pCpQ5AxmH0vw4NhHKGiXA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797847283;
	bh=gnlyUIbPsco9g7rJuaJh8JYm6sljqYCSR1a0yYrUcW0=;
	h=From:To:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=vGZIdWAFpSXwxvDqM4EbMqnDyqqY8SGGyjIdtXx5q4zn0BM7neCfGpybto8+rRa77
	 Ockko4bPEZ098SpvCzZ4hZPN8eP5DSBM1A3lfv2yqT2aV+dbu+YeQZZfbazFgOz59l
	 WPe/aeTCPHk4jTXXee3XbixuEBbn0+GgXb8DfMRGgO+FCbst7ONFGjEvpS/vMKxv3b
	 vHqV9uZ6yCvjQ7hOM43rYuwqqyywtLGwpOChAmIuF//xhGeoBAGvnA1eLzBN+snK6a
	 ULGJ7kgySyy1TWBhlIZqZwPa9yzvFsH6jlEO5achBN9yKInTIP7fobOXm+rRoetvGB
	 jjqzpUUD9RJgA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7F4D94057D;
	Mon, 21 Dec 2026 10:01:23 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9386EDA6
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:29:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 81C7380CF1
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:29:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yVdZn3lTINHk for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 08:29:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 292B580CEC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com;
 envelope-from=ansuelsmth@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Ao0t0dkM
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 292B580CEC
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:29:34 +0000 (UTC)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-4ec860521d9so3341631f8f.3
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 00:29:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797841773; x=1798446573;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=gnlyUIbPsco9g7rJuaJh8JYm6sljqYCSR1a0yYrUcW0=;
 b=Ao0t0dkMcVPS7t5KHHG2Vt3P7y5wPXGdwGHTS9dLLgHQGIPCTatTBb0ks6lsnDPLuF
 HpNoJIouSE/ogHw72wH8E8F2ujnWL4uGwtc6MFD/A5ZBYL49tXs7d+5UcFNcsD0pmMir
 P2JGRAbkxNFO0eZAkdtjXhZqg/+8PKUQus0AB3Oy1RMzn6Hxmy+0NRyyVbApwNvsOA7D
 1HFTMYk/IiZef+AEW4l3G3DpDPV7Z0Dx5CzaN6IAcsBCIph6qXxSACfqxwkqKfc0Mr0i
 Vye2CaaEtvWB2oBvtB5uYWf4SErookVPBBH3vh7xjhGyMiFvlHnPZfHjM2lJtcNU3jF8
 Wy2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797841773; x=1798446573;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=gnlyUIbPsco9g7rJuaJh8JYm6sljqYCSR1a0yYrUcW0=;
 b=oq8hA+yeRLM2h9HdZdgNEq6oUW12EJP0ywQ6oIhtlitKiO0DsAB8r/LzCAngkFGWJK
 ZALvDYCAXcQnDZ5Jo0/aaD3UxRJiFXECIfxl4O95fHF91y8ovO162R9NEIL8ygLdGJw1
 AXzWaQEGDDHuVlsBV0AVlE5YQGV8VGN5gpveD25Ke1ahNpGWeUUIiL9oSJLybSBYRIOO
 6p/gEvqgQ+jvWpDQEgm7rHX2Ix4/bJW9NqKXgqEc04j0JxzjF2mdvSqsklsuMWidVLt5
 mjWPs6tmg2/qFXPtT1jw/GQJLVKNs328p5AmnMfWdE/eKx9szPgxb6k2V61Iqi9C1EeE
 ARzA==
X-Forwarded-Encrypted: i=1;
 AL+hErGQjiuF+ZQGQo7OMq1jfbHKIXtTikXd8dqbGFnLPJeIpDsOcmbsMHGWFe883HIIxpu8LDstCRk=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEmc/dfvqOeOnmvSSQ79xYWiD3WzmMova/TWQohATBO26ybmfCV
 G3Y0EAg4H2oNvmsj2uiO3yxInrobjQaS8B6PXZhbXiNwIehMLFDYmUtK
X-Gm-Gg: AZFdTZcLIbA5SBf3QZqvxbYD+lF4KqYmV9ioCGKaLHEyxAy8c9CsjgickumWCZN/CKL
 Gdu9Md2OEvJY47mPp1zX7IIFGjSpazNg94xqWRxH4sT+W6d9ZxsB49sxqLLEqWAnuzJDNT0QdWX
 TXpOGkCBBQh+wcQcJdOdVnriAGGNJQ6pmCs6/A1zRgbhUbij3WrzXFVFlNVubU4EaaOUDKEb63I
 lhFejP35fCePTJ6FX0JFtKMlg3i3qwlyGlrYd2w1ZfzJPhPahuS/LHULahYkbV6QyC2H9l+OY/T
 FCy7l08dhrm1P42AX9yKchR7+aBDeoYpmGtoNZuyALKJTKk4ntrgZ52Bwy6TetRlUFdCgZfh3b8
 tRUSvEA1LlJ2pdMaog4nsWrtZJBxN8npFP2ut21d2H3dW491eal4zTZLJ8n10MIMTAiq702YzIk
 jx2h0s9hJ9JBC9SL17ec9553PvY/xrO7p9nM4imKIhepMzEKzrCWEeRXlyuS7LErhBtlJPqmIO7
 QlokcmXs3wpDsueIU2iAaqsetH14R+UIlkeNkAT3BPXzGt8yNd5KRc1DWvdgYz1FMFNrX53xFfu
 vojbQB8H+kWz9ViWzx7eofAt4UjIcmcyH0qodybS7pttXvg2UeIiUMI6F/dGhUVuD32dbezfuoF
 3+PeRXqj4UBio8yOlupay7iI1oH/JqGJw6sKTWH9yg4ELsHuLwUcjM3oKcSuteqFicAvVri9irg
 A3iXM=
X-Received: by 2002:a05:6000:4545:b0:4ed:ab26:6410 with SMTP id
 ffacd0b85a97d-4eee1134bc4mr7210086f8f.18.1797841772454; 
 Mon, 21 Dec 2026 00:29:32 -0800 (PST)
Received: from Ansuel-XPS24.localdomain
 (host-80-180-234-241.pool80180.interbusiness.it. [80.180.234.241])
 by smtp.googlemail.com with ESMTPSA id
 ffacd0b85a97d-4efe6eb15bbsm3733564f8f.42.2026.12.21.00.29.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 00:29:32 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Tom Rini <trini@konsulko.com>,
 Marek Vasut <marek.vasut+socfpga@mailbox.org>,
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>, Peng Fan <peng.fan@nxp.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Alexey Charkov <alchark@flipper.net>, Michal Simek <michal.simek@amd.com>,
 "Lucien.Jheng" <lucienzx159@gmail.com>,
 Christian Marangi <ansuelsmth@gmail.com>, Ye Li <ye.li@nxp.com>,
 Daniel Golle <daniel@makrotopia.org>,
 Padmarao Begari <padmarao.begari@amd.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Aristo Chen <aristo.chen@canonical.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 "Maxin B. John" <maxin.john@gmail.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Mehmet Fide <mehmet.fide@screeningeagle.com>,
 Philippe Reynes <philippe.reynes@softathome.com>,
 Vincent Jardin <vjardin@free.fr>,
 Ludwig Nussel <ludwig.nussel@siemens.com>,
 Carlo Caione <ccaione@baylibre.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Chen Huei Lok <chen.huei.lok@altera.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Anshul Dalal <anshuld@ti.com>, Johan Jonker <jbx6244@gmail.com>,
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
 =?UTF-8?q?Jo=C3=A3o=20Loureiro?= <joaofl@gmail.com>,
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>,
 Mateus Lima Alves <mateuslima.ti@gmail.com>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>,
 Tan Siewert <tan.siewert@9elements.com>,
 Neha Malcom Francis <n-francis@ti.com>,
 Charles Perry <charles.perry@microchip.com>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>,
 Kuan-Wei Chiu <visitorckw@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Ana Bobillo <anabobillo3@gmail.com>,
 Frieder Schrempf <frieder.schrempf@kontron.de>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Martin Schwan <m.schwan@phytec.de>, u-boot@lists.u-boot-project.org
Subject: [PATCH v14 00/10] misc: fs_loader: reorg and split to FS and FW
 loader + FIP loader
Date: Mon, 21 Dec 2026 09:29:09 +0100
Message-ID: <20261221082921.77478-1-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 21 Dec 2026 10:01:21 +0000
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series mainly rework the FS loader to permit reading firmware from
container that are not exactly a readable filesystem.

Also splitting out the generic firmware loader infra from the
filesystem-specific code will make adding new loader types easier.

One scenario is when a firmware is shipped in a FIP container as
a generic blob with an UUID.

FIP are mostly used on ARM in the context of ATF.
In such context U-Boot is loaded as BL33 and the PHY firmware
can't be stored in the FIT image for the kernel as U-Boot should
not depend on the presence of the kernel to correctly enable PHY
for Ethernet port.

To handle such case the PHY firmware is stored in FIP with a
predictable UUID.

One example is with Airoha 8811H firmware where the FIP can
have a blob with UUID "d39d2cf2-9bd0-3ca7-93e9-e71b4f9250b2".
(generated from command "uuidgen -n @dns --md5 --name en8811h.bin")

With these example DTS entry:

fw_loader0: fip-loader {
        bootph-all;
        compatible = "u-boot,fip-loader";
        phandlepart = <&mmc0 0>;
        partoffset = <0x100>;
};

mdio {
  en8811: ethernet-phy@f {
    reg = <0xf>;
    firmware-name = "d39d2cf2-9bd0-3ca7-93e9-e71b4f9250b2";
    firmware-loader = <&fw_loader0>;
  };
};

And PHY driver using the get_fw_loader_from_node() and the
common request_firmware_into_buf() it's possible to
load the PHY firmware transparently by just declaring
the required entry in the DTS.

get_fw_loader_from_node() is implemented to actual get the
loader from DT. This was something that was already in mind
from when the FS loader was implemented but then it was
never implemented in favor of a single loader per device.

The first patch is a minor fixup for something that probably
won't ever happen.

The second one is a good reworking of the FS and FW loader
moving the internal struct to a dedicated header. (this is
really to enforce what drivers should use and what
driver should not mess with)

Then there is the request_firmware_size() new OP to get only
the size of the firmware. Useful for case where the firmware
size is not always the same and change across different version.
(the patter might be get size -> alloc buffer -> get firmware).

Then the FIP loader as a basic parser of FIP. This only
read the FIP header, loop all the entry and search for a
matching UUID. If nothing is found then no firmware blob.
Very simple implementation.

This is being CI tested on [0]

[0] https://github.com/u-boot/u-boot/pull/884

Changes v14:
- Fix compilation error with different cast for FIP drivers
Changes v13:
- Rebase on top of next
- Deatch SPI from FS loader
- Update documentation with new SPI property
- Align altera ddr driver with new UCLASS
Changes v12:
- Rebase on top of next
- Improve log error for offset
- Add review-by tag from Simon
- Add additional documentation patch for develop
- Move DT patch after code change
Changes v11:
- Address request for test patch from v9
- Add additional test and comments
- Validate memory for FS test
- Fix defconfig order
Changes v10:
- Add review tag by Simon
- Use min_t for FIP driver
- Prevent double mount of ubi
Changes v9:
- Drop FIP blob in favor of dynamic generation
- Rename fs_loader to fw_loader
- Add additional patch for offset validation
- More use of lbaint_t
- Handle reading 0 for UBI
- Update MTD/UBI documentation and YAML conditions
- Make generic_fw_loader_get_phandle_desc handling explicit
Changes v8:
- Address all the comments from Simon
- Massively improve test coverage for both FS and FIP
- Enable mmc node when needed for the tests
- Change FIP implementation to follow FS one
  (read up to buf size or end of entry size)
  (complain when offset is bigger than size of entry)
- Update related documentation for fw loader
- Rebase on top of next
Changes v7:
- Add tests
- Rebase on top of next
- Fix compilation for vpl
Changes v6:
- Rework to generic FW loader UCLASS
- Account for firmware offset in FIP loader
- Add UBI example in documentation
- Improve variables order
Changes v5:
- Fix unment dependency for config flag
- Move request_firmware_size before FIP loader
- Add documentation patch
- Improve get_fw_loader_from_node() implementation
- use min() instead of custom MIN()
- Fix handling of some return value
Changes v4:
- Rebase on top of next
Changes v3:
- Add review tag where possible
- Check blk_dread ret
- Generalize mount_ubifs with generic_fw_loader_ubi_select
- Fix some typo
- Drop useless ubifs umount (nothing is mounted in FIP)
Changes v2:
- Better handle header include to fix compilation error
  on some devices
- Fix typo for ubifs fix commit

Christian Marangi (10):
  misc: fs_loader: fix ubifs not unmounted on dev_get_priv error
  misc: fs_loader: reorganize and split to FS loader and FW UCLASS
  misc: fw_loader: detach raw SPI from FW loader to dedicated one
  misc: fw_loader: implement generic get_fw_loader_from_node()
  misc: fs_loader: validate requested offset on reading file
  misc: fw_loader: implement request_firmware_size() OP
  misc: fw_loader: introduce FIP loader driver
  doc: dtbinding: Update documentation for Generic Firmware loader
  doc: develop/driver-model: firmware_loader: document new FS and FIP
    API
  test: dm: Add test for FW Loader feature

 arch/sandbox/dts/test.dts                     |  38 ++
 configs/sandbox64_defconfig                   |   2 +
 configs/sandbox_defconfig                     |   2 +
 configs/sandbox_flattree_defconfig            |   2 +
 configs/sandbox_noinst_defconfig              |   2 +
 configs/sandbox_spl_defconfig                 |   4 +
 configs/sandbox_vpl_defconfig                 |   4 +
 ...irmware_loader.rst => firmware_loader.rst} | 101 +++-
 doc/develop/driver-model/index.rst            |   2 +-
 doc/device-tree-bindings/misc/fs_loader.txt   |  56 --
 doc/device-tree-bindings/misc/fw_loader.yaml  | 155 +++++
 drivers/ddr/altera/sdram_n5x.c                |   2 +-
 drivers/misc/Kconfig                          |  52 ++
 drivers/misc/Makefile                         |   2 +-
 drivers/misc/fs_loader.c                      | 387 ------------
 drivers/misc/fw_loader/Makefile               |   6 +
 drivers/misc/fw_loader/fip_loader.c           | 572 ++++++++++++++++++
 drivers/misc/fw_loader/fs_loader.c            | 262 ++++++++
 drivers/misc/fw_loader/fw_loader-uclass.c     | 229 +++++++
 drivers/misc/fw_loader/internal.h             |  98 +++
 drivers/misc/fw_loader/spi_loader.c           | 131 ++++
 include/dm/uclass-id.h                        |   2 +-
 include/fs_loader.h                           |  78 +--
 include/fw_loader.h                           |  42 ++
 test/dm/Makefile                              |   1 +
 test/dm/fw_loader.c                           | 254 ++++++++
 test/py/tests/test_ut.py                      |  58 ++
 27 files changed, 2009 insertions(+), 535 deletions(-)
 rename doc/develop/driver-model/{fs_firmware_loader.rst => firmware_loader.rst} (60%)
 delete mode 100644 doc/device-tree-bindings/misc/fs_loader.txt
 create mode 100644 doc/device-tree-bindings/misc/fw_loader.yaml
 delete mode 100644 drivers/misc/fs_loader.c
 create mode 100644 drivers/misc/fw_loader/Makefile
 create mode 100644 drivers/misc/fw_loader/fip_loader.c
 create mode 100644 drivers/misc/fw_loader/fs_loader.c
 create mode 100644 drivers/misc/fw_loader/fw_loader-uclass.c
 create mode 100644 drivers/misc/fw_loader/internal.h
 create mode 100644 drivers/misc/fw_loader/spi_loader.c
 create mode 100644 test/dm/fw_loader.c

-- 
2.55.0

