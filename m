Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB560606A336
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 16:22:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Z4WxADeq;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=e8WwbNIO
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6BB4440588;
	Mon, 21 Dec 2026 16:22:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cAkch88fEZSc; Mon, 21 Dec 2026 16:22:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5C6A440569
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797870172;
	b=ITr3+EBGmVVQQ9qHPuRaAZM7AOjFO30cBhU69j6CUljoTeorg5dgTL+WbmMZH6/TQ/mD
	 vF040xGNpNYjie4fhcJAdazeWpj6KuC4zwFPzsesyGLM59LSg0vxya5tT9yyCs5A/2u4Y
	 6zih8LKllhBfjqU4txPq4LiGfby9puzqwkKYzF/VAsAjOdFT4fV6CmO/TXQjn+CK3VMZC
	 dzQZLnmZNekNlUQ1nR3is8my/QecurZcnDals/w8MZ8HP8u8J/yAibQPtBqSCJ/OvkyvJ
	 4FiJt9tMuHVbE7x1CXLY/cDLagwoWoaritYJFNlxarEvmoe2KgngbQzh8PP8HIUm2WQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797870172;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Content-Language:To:Cc:From:Subject:
	 Content-Type:Content-Transfer-Encoding:X-Virus-Scanned:X-Virus-Status:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=UDG7isz34uQTIB0AEWxSQmKWRpyJke9UM/nrL35uz2U=;
	b=I3v4D09MW2FJYPZs0N2IpVh4eZiGVt+UajTxyCdBqWruzec+cgbv+6P0hNhSZnWw1Alr
	 auCwC1wjiAl84+ebCYqi/d67fUs9IdehA9JtQYacLCCN4mWAJV5ce4QFCl8Thtgu1eMsw
	 TgcQi7uv2MNGH6dNiUvwWN9fPFIIl/+XLOm7NmmPujl4L5oHAdnKr6XgAPLMPgPtBhd5B
	 6Mh4gBooxjXd6wQ5Z+X7uvAVUjAR2vyigI0q53ZXpCsUfbD3zEciZijyYJAQwdK2SsSBn
	 jOXbD39jVWOGGAgdeh0q9GPt6OuxDJsineg1vobcNiQvnYXOjtRHufO1Y8/43IiQ6cA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=canonical.com;
	spf=fail smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=e8WwbNIO;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797870172;
	bh=UDG7isz34uQTIB0AEWxSQmKWRpyJke9UM/nrL35uz2U=;
	h=Date:To:Cc:From:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Z4WxADeqkClMRPh/Zqdx/cjd/kzPgcpvu3we6xEUmobXoA0DPCoJGZTO6tTQ5BX5J
	 tNq3p74YFR1QK3YxWyJe4niXBEM7nSTcj3xp/1DlS4drEwY8oABzFGKdWJlgl2wCDs
	 FowiTyyuIqelqGDo/woi1EoF/wlhmosVc2m+Dz0sU/bhc7Bw+4VokSjKEG8c6C9EPi
	 j+8SxZU5NUk1t1Z+/G6a99X2V4lI5ZZQgT0EvepXnO9SbB/aw9BUSMJ6eNkAoESdES
	 KIMHuodJ51M2B0Ix3woAsYqvpeamNqeexVVHl41SwrKvmWR8yzEMPBeHCjx1Xf5By8
	 ir2phiCXL8jUw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5C6A440569;
	Mon, 21 Dec 2026 16:22:52 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2718F6C
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 16:22:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 18A0340569
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 16:22:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T9x037mxdAsz for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 16:22:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 98BAB40400
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=heinrich.schuchardt@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp4.osuosl.org; spf=fail smtp.mailfrom=canonical.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=e8WwbNIO
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 98BAB40400
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 16:22:47 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 782D983EF9; Mon, 21 Dec 2026 17:22:43 +0100 (CET)
Received: from smtp-relay-internal-0.canonical.com
 (smtp-relay-internal-0.canonical.com [185.125.188.122])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 413CF8056B
 for <u-boot@lists.denx.de>; Mon, 21 Dec 2026 17:22:36 +0100 (CET)
Authentication-Results: phobos.denx.de; dmarc=fail (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: phobos.denx.de; spf=pass
 smtp.mailfrom=heinrich.schuchardt@canonical.com
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id DEE163FBB0
 for <u-boot@lists.denx.de>; Mon, 21 Dec 2026 16:22:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1797870155;
 bh=UDG7isz34uQTIB0AEWxSQmKWRpyJke9UM/nrL35uz2U=;
 h=Message-ID:Date:MIME-Version:To:Cc:From:Subject:Content-Type;
 b=e8WwbNIO+LozwU9Q9Hoy7JwbxzemOhk+BzOES6U9r6ixGaix/yYTQc9RW035WSnDc
 60vq0QkVJJh0YjGBkuDRHtfIsEHf/jLC8QqAFHmJnwoYzLAXvsWIBcSNjhrRgh8KHp
 kWWET8cZjISDp8Tc3yZkabA1MSbjH71SM/y3vALXP98Tmxx7vW/ejk4K+vl1jOOr1Q
 yuA2uJW/+vdrofiEYRgGK7YZR0/tYAGSvlZYUyfOFHzIxxB6JjYD5/vy+ZayaWj12G
 w0LjnvCV50zxtSQXmrsS1OUL/el4cjAIB9K4VIOu2DVj0eO0QDEZwFyyiyg4p3OP2q
 g44KVMB2VCf37DLXRVc16VxyRp7g78B9mBvunRFHO2ZBLraIk3SIccCQQCZTFSs0r2
 ayd32S9qRtU9Du852hUpAOlhpfQ48xj1q4skNwyo3aaECnChR0poGSYTV+RKle4vKi
 tRdmZgY8k/+c4v6sBkEfGQ4P3Y2CR2lGIESPqJkH3bMFMgD4uAqyFZK2tRljZk+9Jo
 Czb7o8nnMlfDRTNSBVZc25lJZ9B4TxXVF2dGTZj9UqjmbATzl25p0jlckKPyCcUjvp
 0BlBOqx7gs6hTx0dYtLEq+UmYd1WXEkPeiVin6NlSA8z7SXWeEHgMqInY6v/ufOm6w
 IbWbOjv/6znSXzW4pO2NTozs=
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4bc07bcb7ebso2557505e9.0
 for <u-boot@lists.denx.de>; Mon, 21 Dec 2026 08:22:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797870155; x=1798474955;
 h=content-transfer-encoding:content-type:subject:from:cc:to
 :content-language:user-agent:mime-version:date:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UDG7isz34uQTIB0AEWxSQmKWRpyJke9UM/nrL35uz2U=;
 b=doAtmR8KSCiVI7/i1Cl34KZ6RwXSjF8twMXqtJaD7PloBiCGOktm8IJbJqo4hp0pBG
 ej8twbTExL3rbdmBxpV/vKh9ebYLkeFPwGf/Nh0iU5XLJC/fZ71vldy7ZUEiAOk/DBhR
 K5NQPESliXx85Yq5zqeCaowHL2Ul/fhJyrjtQgwXIJrHEtLfVX1agY+FMR8+ihYylvT3
 gg+916wSBpgFf6QVALVuduT50Z3ZRlORiphfwyb4SzP+4HRcu3eHfRz3SQLiRHC3BGoT
 huDs6QZF5droYnNwaY3+KN9Kykdx6yB4bI/k5dgRXDm1nUGElUYOQA4Bw7YrJryJnx6h
 fTvg==
X-Gm-Message-State: AB4q+uE+ztV8QTbAYG7ZgvuLSP4Dy1YFMoId0cl2Nj90CebOVkS7GYXJ
 vPLf4G0XHBCIMN48+XrzSoE9LiuPMyQvJoSkKP7RSKjhzlomqBydlbd/gWyi75EBr8Z63pZSJ77
 9cd4+ihQSSgawuRI8fuLJ9mSCK4e6mokOgXg1O7yt4kb9jXYyc5Vqva+sjrnJSVQtfwkngQk=
X-Gm-Gg: AZFdTZeo5sp2zv9nJgbA28d+cR5BV3nRUBzOwar+tCoG30XtXoYYp5K1bIn/TdP1qTc
 nZu/5LSRxHwnApbJg2ab9Uc76vybOXqfExq0POBjpEQvdrjrInIOb5GnH7MlbEbjuBeKp8S13qY
 lZn3ElnE/2cfoIJVM//hn/HXT4N/JB9IBqLEoqdWy3vDOPYztKmuvYX3jQBdCs0CmZLdH5b7JNJ
 vi6IdNNEuUW2QK0I6auZhMA2zVkU5ZYKl98OcPikNNGZ/DvayFZDWnQwEfQtxLgcWmhzXtm5mTN
 vzZc3sAso4TKJAxM5dVPGhunMpMpqUN2F7TAep57rymBPyNa4zJik86PZFhlaioz194G0OVmx1B
 t9WYT/QNZaudLeDH7WJoT731AfhEwDyRuSfp5jERLDSb9Ka8fkCsdSA+JJxuM7tvW8ZtrWbB9lo
 VUp7W7eW7pjj+SZh3l+lsQ2x3gzbp1akZ9auswVVR9ZHz3CY5OGNG5INzKjCW6E/gN8r41oX+zf
 /s9Ub+ySlw=
X-Received: by 2002:a05:600c:4183:b0:4bd:912e:4f43 with SMTP id
 5b1f17b1804b1-4bdcce55da3mr6685405e9.4.1797870155490; 
 Mon, 21 Dec 2026 08:22:35 -0800 (PST)
X-Received: by 2002:a05:600c:4183:b0:4bd:912e:4f43 with SMTP id
 5b1f17b1804b1-4bdcce55da3mr6685165e9.4.1797870155176; 
 Mon, 21 Dec 2026 08:22:35 -0800 (PST)
Received: from ?IPV6:2a02:908:1242:30e0:47f2:9d00:ae59:f88b?
 ([2a02:908:1242:30e0:47f2:9d00:ae59:f88b])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef405b942dsm18137367f8f.20.2026.12.21.08.22.34
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 08:22:34 -0800 (PST)
Message-ID: <39f2523a-a99a-41dd-ae52-d91fa6302501@canonical.com>
Date: Mon, 21 Dec 2026 17:22:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: Tom Rini <trini@konsulko.com>
Cc: U-Boot Mailing List <u-boot@lists.denx.de>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 =?UTF-8?Q?Vincent_Stehl=C3=A9?= <vincent.stehle@arm.com>
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Subject: Pull request efi-2027-01-rc6
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_FAIL,SPF_HELO_NONE,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dear Tom,

The following changes since commit 901903cd41243df6d3c0a724cfe50d504e87ec3b:

   MAINTAINERS: Update Stefan Roese's email address (2026-12-18 10:16:44 
-0600)

are available in the Git repository at:

   https://git.u-boot-project.org/u-boot/custodians/u-boot-efi.git 
tags/efi-2027-01-rc6

for you to fetch changes up to f2037998e9cfffa578bfc36531b86660e4271fa9:

   efi_selftest: reproduce divide-by-zero condition in 
SetVirtualAddressMap() (2026-12-21 11:44:15 +0100)

Gitlab reported no issues:
https://git.u-boot-project.org/u-boot/custodians/u-boot-efi/-/pipelines/2550

----------------------------------------------------------------
Pull request efi-2027-01-rc6

UEFI

* harden EFI image checks
* prevent divide-by-zero in SetVirtualAddressMap()
* provide unit tests for both

----------------------------------------------------------------
Ana Bobillo (9):
       efi_loader: check the NT header size in efi_check_pe()
       efi_loader: do not start an image that cannot be measured
       efi_loader: reject a PE section whose end wraps around
       efi_loader: check PE section raw data against the image size
       efi_loader: check the relocation table against the image size
       efi_loader: check certificate lengths in efi_image_authenticate()
       efi_loader: refuse a PE image of an unknown subsystem
       test: lib: add tests for the PE image checks
       test: py: test invalid certificate lengths in signed images

Ilias Apalodimas (6):
       efi_loader: simplify efi_image_parse() for 32/64bit images
       efi_loader: check the PE headers in efi_image_parse()
       efi_loader: require a power of two PE file alignment
       efi_loader: check the PE certificate table without wrapping around
       efi_loader: check the hashed PE regions against the image size
       efi_loader: copy only the PE headers to the loaded image

Vincent Stehlé (2):
       efi_loader: prevent divide-by-zero in SetVirtualAddressMap()
       efi_selftest: reproduce divide-by-zero condition in 
SetVirtualAddressMap()

  lib/efi_loader/efi_image_loader.c                  | 394 +++++++++++-----
  lib/efi_loader/efi_runtime.c                       |   4 +-
  .../efi_selftest_set_virtual_address_map.c         |   9 +
  test/lib/Makefile                                  |   2 +-
  test/lib/efi_image_loader.c                        | 513 
+++++++++++++++++++++
  test/py/tests/test_efi_secboot/conftest.py         |  31 ++
  test/py/tests/test_efi_secboot/test_signed.py      |  36 ++
  7 files changed, 876 insertions(+), 113 deletions(-)
  create mode 100644 test/lib/efi_image_loader.c
