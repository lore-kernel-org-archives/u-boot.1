Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D215606A322
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 22:23:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EJJS6msb;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zm9AbkDM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 34AB960678;
	Mon, 14 Dec 2026 22:23:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PipQaQc--zJu; Mon, 14 Dec 2026 22:23:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EFD13606D9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797287031;
	b=OLVBun9va/4xpODsn8pt8mEHbIUJyOu2ku0pyLh/jXP7JIqIcvgU+1wj3QshuFtr4AOv
	 IHSMALXtQ7C7ln8ZWsAJybqH2W3X6tt1x6KD9REwf93R314fR6nC99ULUZlRmrxEgjP5L
	 Ki1VpstwfjHyHaByibKzLbkA42Cv2akfDuuPQ0QAYXfobk3ERafYOjUJCP3FzscDTDriE
	 6SQfdSC62OJFSCkvtzAQJyc75nahiZIWVuXC/XGi+wXGDmM6CjNP4URt7tcNkOzkCOTiG
	 Pl0X70FvIYSGQ1+bwgtsyEncfSPxnEwp+W9WCfrt6NU/i1r48lXeERBUD70nW2pXrBw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797287031;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=NQBjIP9mL1GfupH97kBLQ3gAQAaeXsMUOH+aiTdy9ls=;
	b=kQNGGgDyMBzV8lRcwIS5p88xJbmvIGyhPNISuuYq3GvlRe3zcop/BWQ8T7LyOAiTXqgp
	 DdZRDU8jlSWh3nyt6Jj8G3V5a4dp4+T82/mpkmIJ0C13Rovdf5VoztEBLpOkFgT+c/xuZ
	 /Gtu+dGrjJe4RHu8aoiynzmX0s1yKs2h27ftXGnGfayXJVDb7Dbu/orKbSKHPypPu7bDI
	 q/FX4HipAcrNYtLjYQ4FcAP/VLDP3xjYp3ORe6olPLYpR6lCCxaaGVtCgwfEC5RvTmFWl
	 uiCeh7t52cglLdUXfo0oMRC9wpVF6Dhr7Fw7ncOJQKkiqrsuPqJREpF/4DbxxsJjidA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797287031;
	bh=NQBjIP9mL1GfupH97kBLQ3gAQAaeXsMUOH+aiTdy9ls=;
	h=From:To:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=EJJS6msbyaW9QfaXCFTLGr8NPUY6o+zCjpA/YFQksyo34gzs8XWbd8Ze6qc9TQ+eB
	 JV5k/qPtTT53Kx/ESgOvUchhXlSeyBXXWUds2Rwravddhje2hVFGROA4Fr6kru7L11
	 30mb67YFVjs/AjPaAIEOyppoCYIJaTmA0CoZwAYhNHKWQmF+bGbp2vAwMvQ0LGhlvf
	 xyXt1Fmho6o96/Ut60PfwO+eQQ2U+zkBHJhvlB3o26Q1ZIuf9g38AJqxBlYFROTYxm
	 o4KZXO7Z3mubOErPh7elsoWmowaoSmJTy05r1KqfWW8B0ZUAgzco9rVeQundmFp20R
	 ubmJ8CV26iTpQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EFD13606D9;
	Mon, 14 Dec 2026 22:23:50 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C463C4AB
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:34:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AA17340076
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:34:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d-KKT_GA_SG0 for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 18:34:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5737E40048
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::332; helo=mail-wm1-x332.google.com;
 envelope-from=ansuelsmth@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=zm9AbkDM
Received: from mail-wm1-x332.google.com (mail-wm1-x332.google.com
 [IPv6:2a00:1450:4864:20::332])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5737E40048
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:34:29 +0000 (UTC)
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4a35a60499eso30000775e9.0
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:34:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797273268; x=1797878068;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=NQBjIP9mL1GfupH97kBLQ3gAQAaeXsMUOH+aiTdy9ls=;
 b=zm9AbkDMAIhyybSxuUDQzh77frhGS/675dSNGTUqtbe7DaCoCg2HI/wriLt83jT+LQ
 HXNk3H+PAAhM+mqnXRaV/7YENlOZOYemBsAwmA4A4fQa87YOsdH8DT7L+VfrUZzzmTyz
 x5TxBO+nhjXvtdBkAf2rbgnFHMFr4/VkqTvkDoEZ205dD2MN9AjQ4Q4FYbzSlUHiZM0w
 rF9fIQuGBUmCzV1qZW47gG3Q7CMrwhKRBv8DRUNZac739tH6ZHet9QV8dcMhpvAEyzDy
 uuAVyVWtATFpSNcRDr9KZ7MB/18t5C8bNQAvarcMdt2meMYhx92ubwXRaN2JB0E1l0Xq
 jseA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797273268; x=1797878068;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=NQBjIP9mL1GfupH97kBLQ3gAQAaeXsMUOH+aiTdy9ls=;
 b=aIPZT1c+/dF1PVg+FmobumyKRbHgxPcH9yqD4yJgTOM15BNETrYjj1C4ijkI8WGe78
 X1SW9xZaMknA8uXNyQAZSbdwW7c2RnpXWqXCVi3BMwD3MOGMTj1Wzp4rxbM6wecLlFD0
 OrZ4WXhAiumf7aiHSOUKctulb812WPLFCIGBmswWfZNNhcPz5PGlN/yVlIFd6KkT/ZQ1
 UlR3AYKxRp1ADNfZYa81gtbhqLFsqNwzvD7EnltrnjeA0QItvFTZ/BKC6R1upY8+q3DF
 DrcAeE3MyDrlP99PwrQgz5k6C760a+a5FrzaWi5ueokfG1ih4YrTGcdHA8l4TALsHy+1
 QiZw==
X-Forwarded-Encrypted: i=1;
 AL+hErHYA+qoCdvngznugiMo8jYf/2jSPXbGVKKHlCxwW/UnXwYseIV22o37mtMIIOL7WM2JWVBnzBg=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z88m5Z/ajMeW4AS4C/oIJ3DvTHzmenxDmqFcKgCS+2V/VMJ4LGw
 vTVF9B6rAoIESgF8++LDH81jY8bA9z3tJzjrfLIKK/MQXoi+GBWnrM8D
X-Gm-Gg: AZFdTZcgPXwKBPlH/VBDmjOYQXbkYcJismHvDRK8BFws6gCN9UfKAEBRxvad+lJmPNe
 5j3VWIwi/7NC4jTGb1/OiYGcrSbRiDvok4psaAb66NkkGUXyof4yEOkRlZuo3knRvZBot3Zp867
 mkdK6szlR+1hMrqSU1l6T7nvsdmxAYPR+WoYzAnbbFmbfEui914yBJzMluhZ+Dg3NE2zAMRtnbp
 /MvPX/xB3B4XhvQSU/p21JC4jL/SlxCaI6TNnN48XW0UMFLXJwpW9VpbZYu/wGlG+ZXUB2BCuDI
 B1MeqX+QIiddb1I2WfsCD6IHwAwIpKSaOaZZ44kMWXi+8PEhW9rkxy+etp7OibUJfHePLh1Jxdo
 Et4ARWodKDn9XOeei4uBpHehKTHt2F+1pkhFI672Srms37OUzLKEhuI0HMx0AcropsxCBHukjyh
 rTkYAXJUjBDzOP2r360zvl9yoIGcynQPUlxsUTW6qtzJZk/QbxpFSJz2JtAPHV5KZ8lRdOZpclP
 QE/q2hGQXHDbUad9RkaaFXYhrEJl5JnZ0t33mZogb6GdmbBup/zo2f5nQAyMrRfk0ukgalMYSam
 zyuDJRbMgYw/nyiSLRM7ORSKAwMq+iBEVw9LYEvnArQLXOMPgYHoFd2StCOqlf/6SlOuNaSkPZo
 5l5/smt5OyknYTUjlrTXLCGQddEBMQEZXIw==
X-Received: by 2002:a05:600c:310f:b0:4bb:d968:7cd6 with SMTP id
 5b1f17b1804b1-4bc3688d821mr128071755e9.8.1797273267644; 
 Mon, 14 Dec 2026 10:34:27 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it.
 [93.34.92.103]) by smtp.googlemail.com with ESMTPSA id
 5b1f17b1804b1-4bc27bf1a3asm216081365e9.1.2026.12.14.10.34.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 10:34:27 -0800 (PST)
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
 =?UTF-8?q?Jo=C3=A3o=20Loureiro?= <joaofl@gmail.com>,
 Aristo Chen <aristo.chen@canonical.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Pranav Sanwal <pranav.sanwal@amd.com>,
 Mehmet Fide <mehmet.fide@screeningeagle.com>,
 Philippe Reynes <philippe.reynes@softathome.com>,
 Raymond Mao <raymondmaoca@gmail.com>, Vincent Jardin <vjardin@free.fr>,
 Ludwig Nussel <ludwig.nussel@siemens.com>,
 Carlo Caione <ccaione@baylibre.com>, Julien Masson <jmasson@baylibre.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Chen Huei Lok <chen.huei.lok@altera.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Anshul Dalal <anshuld@ti.com>, Johan Jonker <jbx6244@gmail.com>,
 Mateus Lima Alves <mateuslima.ti@gmail.com>,
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>,
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
 Tan Siewert <tan.siewert@9elements.com>,
 Neha Malcom Francis <n-francis@ti.com>,
 Patrice Chotard <patrice.chotard@foss.st.com>, Yao Zi <me@ziyao.cc>,
 Kuan-Wei Chiu <visitorckw@gmail.com>,
 Leo Yu-Chi Liang <leo.liang@sifive.com>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>,
 Charles Perry <charles.perry@microchip.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Ana Bobillo <anabobillo3@gmail.com>,
 Guillaume La Roque <glaroque@baylibre.com>,
 Frieder Schrempf <frieder.schrempf@kontron.de>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Martin Schwan <m.schwan@phytec.de>, u-boot@lists.u-boot-project.org
Subject: [PATCH v13 00/10] misc: fs_loader: reorg and split to FS and FW
 loader + FIP loader
Date: Mon, 14 Dec 2026 19:34:01 +0100
Message-ID: <20261214183418.1308958-1-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 22:23:49 +0000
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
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

