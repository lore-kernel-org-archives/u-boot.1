Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB66606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:09:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=w19a/oc1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ECxoK7/m
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A17CD60B3C;
	Thu, 17 Dec 2026 08:09:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C6W5b_1080ak; Thu, 17 Dec 2026 08:09:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9B5CB60B5D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797494998;
	b=QMJMND0CLrzr0n8v926JV8IPbIXOstC89fQBOaLxrZCR6WF5DA+RiM31kRrpdVTBQ7UZ
	 E0lOwZACAsgbeZeVKXmEX7ioxlqiRBwiwOVfIEd+st2Z9K/8q5tfKDr560Jw9/seuzy0O
	 slhUVGhtOuG65n52ca0bqjeKbX8BNucKoIGpwMoQXxDE2d2feH3BPzer9f3SH7ZvH4Rzt
	 bWA4RwlvqI2mt7D//7K57x5Yri3r+qKlXy2OEfjrnhIQ5VNxbBdOcEa4YmxGyUBtlxQHe
	 ibx+DZOnWBQU2WgbY67p0xazWr0stYWIXTOTR1F277DyP5CyuwFZTcl9AVvLMY6Ab4Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797494998;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=/1JzkWsEJU43nBl8lfwtpIkl4HHLNmpFVVayJs6y2MI=;
	b=qNabcP0v3BtKp67sZMwZnwstaq4TB0dYmcA0aPHqu19WtaBewr3DP+c7sTOikeG8QNex
	 dM0GDk3AIenfe9gy9UnPL6SmtLJ7zOndGQcBTDcxAqP3phGdBd84FtbG8lAR2ZZYk7JRM
	 tD8gKeYdNvTY2Fqarvam0mj/+y4CJoGytE/HL/20DG6mZUlAnyCXTx9JDgsPEMeHPaqfJ
	 tdJhdg1kdUyV77lccu40yUydyZqAJEKJFi8XI8dPNQhTN4Co/V/DXK0gKVBEZukPS2cy2
	 vg6CiiaFAq1kEuuHZeeOXdSo6rI1073cGriurJ2YWklNy5oT3BEWntI96p7kCBQ2iew==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ECxoK7/m";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797494998;
	bh=/1JzkWsEJU43nBl8lfwtpIkl4HHLNmpFVVayJs6y2MI=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=w19a/oc1gdY6LuC3JglFtCunE3vsn5D51yUdUiDW5YCgPs9x9oHiH3F0TAlRtKBMf
	 J24Ky7lTQuk4j2XFMlU0JqS9B5fL/GEW9MC7yrkGg/kIwNHX9BLPH1aW8xiMzq/Xzr
	 J8ecNiD9+F5KzxYaKGYQfUqKTdo8L0WUAuqhzhWmbPwG36oXskL93dZ5paY7vWwNgj
	 8eGQwathnFxFs2Y32KvGczSn6bPC5wmtzxKtPjXa4Fhef+t7kdP79unTAYfI+0VfcG
	 WIrRBilvJ+OurgB5sj5XIaO3gKoVRFfw7KHaWYYbRfFh7XpEJCU5cJGClJNDobsHTN
	 IhcbDEVX1wSDA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9B5CB60B5D;
	Thu, 17 Dec 2026 08:09:58 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C2975F3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:09:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9C29F60B5D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:09:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nR8H9a2UQhgf for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:09:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B107560B6C
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=ECxoK7/m
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B107560B6C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:09:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 02753441A2;
 Thu, 17 Dec 2026 08:09:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60B631F00936;
 Thu, 17 Dec 2026 08:09:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797494995;
 bh=/1JzkWsEJU43nBl8lfwtpIkl4HHLNmpFVVayJs6y2MI=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=ECxoK7/ms8is9xoDBchUqf4z7lCxUi985A1IJQ/7iu7y/7YXRK8Gey82sOeBej9l3
 7h0ibWQQQygrDAnVyxwGrlgEK2GqB+u2nYZLul610wrjhUdTtniWh7Vy5ShsbhoIMX
 PdxvKeuQcM8rRxX7ByYBH9c4Qc3z3+38Cagb17Ol7IVMmO8Zwvw2foeqS/0dnVkd0o
 Mh86UJaWKr8NZmXjSKCEIDAssyX6ztEU4dkPuc41UzzlS+OrW6O0D0XEcyQnip6sl2
 d9rPb6fnK70Eyc4RzA6CpdCjLh0ELmhuShNbtsKIMoHSGyC9NXQPOClo6yAN8lCzoX
 M2NB9m/G9znjw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 3/4] tools: qcom: mkmbn: Add support for ipq5210
From: Sumit Garg <sumit.garg@kernel.org>
To: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org, Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Tom Rini <trini@konsulko.com>, 
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
In-Reply-To: <20261124-ipq5210-v5-3-b509d2b05180@oss.qualcomm.com>
References: <20261124-ipq5210-v5-0-b509d2b05180@oss.qualcomm.com>
 <20261124-ipq5210-v5-3-b509d2b05180@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:39:42 +0530
Message-Id: <179749498246.26825.14410474013082795438.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5977;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=ToBrbazj6quPFwKRGeK4EX0j3o7sjbjtGz4doaEKL0M=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVZ5wyns7Rop85M/NSTeXkDdOjHj+/Z3f+WZe4bvmzy
 vwnlWxhHaUsDGJcDLJiiiypX79N2yb0rzbU6gQPzBxWJpAhDFycAjAR+y0M/733nYpblHX+VcjJ
 B3PurnjLs+10E6cqr7iqgqb+c6UCHXFGhq8vq3n7d83k+DmTZ4/ehiXzXn5c5KvwQ3PO5jkNmVz
 /VzIBAA==
X-Developer-Key: i=sumit.garg@oss.qualcomm.com; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> - Add ipq5210 entry to the 'boards' table
> - Add an argument to specify the U-Boot Proper/SPL load address and
>   drop it from MbnData
> - ipq5210's boot rom expects the SPL image size to be 4-byte aligned.
>   Enable the mkmbn script to pad the image to 4K.
> 
> Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
>
> diff --git a/board/qualcomm/config.mk b/board/qualcomm/config.mk
> index 769e4a51ca0..1752b651402 100644
> --- a/board/qualcomm/config.mk
> +++ b/board/qualcomm/config.mk
> @@ -8,7 +8,7 @@
>  # Create Qualcomm signed elf images
>  CMD_MKMBN = $(srctree)/tools/qcom/mkmbn/mkmbn.py
>  quiet_cmd_mkmbn = MBN     $@
> -      cmd_mkmbn = $(CMD_MKMBN) $<
> +      cmd_mkmbn = $(CMD_MKMBN) -l $(CONFIG_$(PHASE_)TEXT_BASE) $<
>  
>  u-boot.mbn: u-boot.bin FORCE
>  	$(call if_changed,mkmbn)
> diff --git a/tools/qcom/mkmbn/mkmbn.py b/tools/qcom/mkmbn/mkmbn.py
> index 8d2078acc30..da4d45b600a 100755
> --- a/tools/qcom/mkmbn/mkmbn.py
> +++ b/tools/qcom/mkmbn/mkmbn.py
> @@ -18,6 +18,8 @@ import sys
>  from enum import Enum
>  import struct
>  
> +MBN_ALIGN_SIZE = 4096
> +
>  verbose = False
>  
>  def log(*args, **kwargs):
> @@ -56,42 +58,40 @@ class SwId(Enum):
>  class MbnData:
>  
>      # sw_id 0x9 is aboot/uefi, the most common
> -    def __init__(self, loadaddr: int, version: int, sw_id: SwId = SwId.aboot):
> -        self.loadaddr = loadaddr
> +    def __init__(self, version: int, sw_id: SwId = SwId.aboot):
>          self.version = version
>          self.sw_id = sw_id
>  
>  
>  """
> -This dictionary is used to map a board or platform to the appropriate load address and
> -other MBN metadata. When adding support for a new platform to U-Boot, the appropriate
> -data should be filled out here. The load address can typically be determined by looking
> -at the uefi.elf or xbl.elf for the platform. For the uefi.elf it is the load address, and
> -for xbl.elf it is typically the RWX section in the middle, just BEFORE the section loaded
> -at 0x1495xxxx or similar. Looking at similar platforms in the table below may help.
> +This dictionary is used to map a board or platform to the appropriate MBN
> +metadata. When adding support for a new platform to U-Boot, the appropriate data
> +should be filled out here. Looking at similar platforms in the table below may
> +help.
>  """
>  boards: dict[bytes, MbnData] = {
>      # Exact matches for boards, these are preferred
> -    b"qcom,qcs6490-rb3gen2\0": MbnData(0x9FC00000, 6, SwId.uefi),
> -    b"qcom,qcs9100-ride-r3\0": MbnData(0xAF000000, 6, SwId.uefi),  # Dragonwing IQ9
> -    b"qcom,qcs8300-ride\0": MbnData(0xAF000000, 6, SwId.uefi),  # Dragonwing IQ8
> -    b"qcom,qcs615-ride\0": MbnData(0x9FC00000, 6, SwId.uefi),  # Dragonwing IQ6
> +    b"qcom,qcs6490-rb3gen2\0": MbnData(6, SwId.uefi),
> +    b"qcom,qcs9100-ride-r3\0": MbnData(6, SwId.uefi),  # Dragonwing IQ9
> +    b"qcom,qcs8300-ride\0": MbnData(6, SwId.uefi),  # Dragonwing IQ8
> +    b"qcom,qcs615-ride\0": MbnData(6, SwId.uefi),  # Dragonwing IQ6
>      # Fallback/generic matches since most boards for a platform will
>      # use the same load address
> -    b"qcom,qcm6490\0": MbnData(0x9FC00000, 6, SwId.uefi),  # rb3gen2, rubikpi3
> -    b"qcom,qcs9100\0": MbnData(0xAF000000, 6, SwId.uefi),  # Dragonwing IQ9
> -    b"qcom,qcs8300\0": MbnData(0xAF000000, 6, SwId.uefi),  # Dragonwing IQ8
> -    b"qcom,qcs8550\0": MbnData(0xA7000000, 7, SwId.uefi),  # C8550
> -    b"qcom,sm8550\0": MbnData(0xA7000000, 7, SwId.uefi),  # C8550
> -    b"qcom,sm8650\0": MbnData(0xA7000000, 7, SwId.uefi),  # SM8650
> -    b"qcom,qcs615\0": MbnData(0x9FC00000, 6, SwId.uefi),  # Dragonwing IQ6
> -    b"qcom,ipq5424\0": MbnData(0x8a380000, 7, SwId.aboot),
> -    b"qcom,ipq9574\0": MbnData(0x4A240000, 6, SwId.aboot),
> +    b"qcom,qcm6490\0": MbnData(6, SwId.uefi),  # rb3gen2, rubikpi3
> +    b"qcom,qcs9100\0": MbnData(6, SwId.uefi),  # Dragonwing IQ9
> +    b"qcom,qcs8300\0": MbnData(6, SwId.uefi),  # Dragonwing IQ8
> +    b"qcom,qcs8550\0": MbnData(7, SwId.uefi),  # C8550
> +    b"qcom,sm8550\0": MbnData(7, SwId.uefi),  # C8550
> +    b"qcom,sm8650\0": MbnData(7, SwId.uefi),  # SM8650
> +    b"qcom,qcs615\0": MbnData(6, SwId.uefi),  # Dragonwing IQ6
> +    b"qcom,ipq5210\0": MbnData(7, SwId.aboot),
> +    b"qcom,ipq5424\0": MbnData(7, SwId.aboot),
> +    b"qcom,ipq9574\0": MbnData(6, SwId.aboot),
>  
>      # msm8916/apq8016 has an "aboot" partition but the process is the same
>      # They use header version 3.
> -    b"qcom,apq8016\0": MbnData(0x8f600000, 3, SwId.aboot),
> -    b"qcom,msm8916\0": MbnData(0x8f600000, 3, SwId.aboot),
> +    b"qcom,apq8016\0": MbnData(3, SwId.aboot),
> +    b"qcom,msm8916\0": MbnData(3, SwId.aboot),
>  }
>  
>  parser = argparse.ArgumentParser(
> @@ -100,6 +100,9 @@ parser = argparse.ArgumentParser(
>  """
>  )
>  parser.register("type", "hex", lambda s: int(s, 16))
> +parser.add_argument(
> +    "-l", "--load", type=lambda x: int(x, 0), default=0, help="Load address"
> +)
>  parser.add_argument(
>      "-o", "--output", type=Path, default="u-boot.mbn", help="Output file"
>  )
> @@ -149,10 +152,18 @@ if not mbn:
>      args.output.unlink(missing_ok=True)
>      exit(1)
>  
> -log(f"Detected board {match.decode('UTF-8')} with load address {mbn.loadaddr:#x}")
> +if args.load == 0:
> +    error(
> +        "Cannot proceed without load address.\n"
> +        "Ensure CONFIG_TEXT_BASE/CONFIG_SPL_TEXT_BASE is set\n")
> +    exit(1)
> +
> +log(f"Detected board {match.decode('UTF-8')} with load address {args.load:#x}")
> +
> +data += b'\x00' * (-len(data) % MBN_ALIGN_SIZE)

The commit message says the ipq5210 boot ROM expects a 4-byte aligned size, but this pads
the image to 4K for every platform. Why 4K, and is it fine for all the other platforms too?

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
