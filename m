Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE859606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 21:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EOJVeXSK;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=e5qKpo5K
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F338740AB1;
	Thu,  3 Dec 2026 21:49:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZCJ6Fa5kycAL; Thu,  3 Dec 2026 21:49:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3768840A58
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796334553;
	b=RNhC4fBpnX04xrkwJrgvZoun3H52eThB9H4coKMHdrUNyfmqspLxkWBOoXXHAzAV+PLp
	 GPn283TnUjP7IyoR1O/hYaIybHJ4Be6m7Z9EMhpczA2Sks9UFuluq1Dgevr9GhgXppVrr
	 CoQx/pq3m0apfj77xDa+5vrQzPTPc/6VLFW+T6wxJAScd+looPG5BrkdULjdDs1936QWg
	 IxH1SVYkXmZ5cObmB4FzErTM9oliBzwQYYWroVvBVJCd4q9smSMkm2drf3GqBh+KHsRDE
	 N6/CjBe1PlbQRXnRAWnHTZ01MgqaHVyPOK3PU9LJDw/Kl2SLwL2YgDiA8OTgC+1Eu2w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796334553;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=FVNxsOXMJQj5bdEm7pndBmUZtdT30pSR+UA5qQRd+Es=;
	b=Y1seHzC+TEwYXh1Y0kiaQxWQy3Le4xjU4S2YW1ytakz13rtOHJ/b792IZbzePbo5X5ol
	 Lyxe8l9FzlkKu7NKYEr0I0zmUIo/IAooY8vpy2xFMTwLRYn79OTYAHFTQgL34OA9aeo8e
	 gkg4ccGmh2yGSrQe/dmI/k+MDbqzi+h6lXbebdaG/AV+7L1yKBhPNEDfxKZkJZndkEdUf
	 NLtIsm4p+bTvLlSYORF1i1fVe6Iy1jiY4L9nAzhzGUnxRU5pzjzJnI3vF1x0AHS1EzZv9
	 Zar5cw74oX018rRPkRIf7AX7nmWFwc3ap0uIj0A8LjAGMfi4DOltFhfnSvbEMyxuO+w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=e5qKpo5K;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796334553;
	bh=FVNxsOXMJQj5bdEm7pndBmUZtdT30pSR+UA5qQRd+Es=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EOJVeXSKiXOBAmIe2gtowPaiv4oHIIt/+9jeD2eo7uBQ6lNndiEmfcXP/uVVcsvf+
	 Xw3QwbYWjRCN5ur/hkvOvfz02EXFGd/MuSykwzErQcnq9N5y5cd5UC33OjY93BhYIj
	 2l5ZPMlVUQYV8E09vEnlMS49JE4zJ3tax6w5+Dqj/oUqvBeUMW/t36k9LYmeu94zmN
	 0DYddBGacyCIPUH7KJ3aLcDChepDyoD7B67J4NP5VtrtnI067GW3wGCv4Ixg9Q+Mue
	 eJW+oWDsKky9ycgMhRclrfJ9p1/RdxNh23eWjXIUUMojYLB1mRgawIVKd48/uKuPlS
	 BphLoXw4O+6xw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3768840A58;
	Thu,  3 Dec 2026 21:49:13 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id CFD23A11
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 21:49:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C1DBF40A58
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 21:49:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o9kJtnP5otgF for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 21:49:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6763640562
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.123;
 helo=smtp-relay-internal-1.canonical.com;
 envelope-from=heinrich.schuchardt@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=e5qKpo5K
Received: from smtp-relay-internal-1.canonical.com
 (smtp-relay-internal-1.canonical.com [185.125.188.123])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6763640562
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 21:49:08 +0000 (UTC)
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 261D83F927
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 21:49:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1796334546;
 bh=FVNxsOXMJQj5bdEm7pndBmUZtdT30pSR+UA5qQRd+Es=;
 h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
 In-Reply-To:Content-Type;
 b=e5qKpo5KGUXe7YpsgMUkecXjD6FXUG24gOPYaXG9gRNzLqbt5ABhyTD7aCrA0XQWp
 TlnXmx/gb2/bfB3JkveDIyzztZgUzLdCXALzMBoQTmi+WszDSqZauR/ErSOieUunAK
 /pnVe85oRkqsslAtuOLCVkO+0GZhORvK9fI3RKx30t5OXCNaRBmBzLs+z/1IpBSdPg
 z4JKICZ5s303g+rHNSJ3TYKC2dV5SvntJuzZ07Fxv7gTR7zWydZW/sroRX8fveuKTw
 xgJyVOB+2vV1o0PZG0NVeQ6LT/UrVIZNr288zpj3D5ZaztcJ1QTDf5HRckLHhgE1RO
 bzftykfLBxdLyMkNLNjHpE8m0FMjoil8MrQG70P6YVYpmiOX/ZPtIwGR4XVF6YJ4o2
 +b9x5bQ6VQMn/eu8fiyuaqiaBWEVuV9zGMbQjk6F6arrPU4f83B5Nt8jkp7YI89G/h
 TnQlAFRvpHtffBjihSvHRQ0YTRQv5s0tB9UPyAsrhffTIgJTYjSlB6OGbzGQqwWsbk
 VZ46U42pybbtmPVDEuF3wPNXAsWhvx/wCoTE+uGOZ1MWWYQeVodomDlOTXLPDGkVmB
 1yFQxsZRE8Y7BpVL2Vfd6/RVzZfNb65RZ3lTHm/E6IIM/VsjLaTmRU4j/afmPz86Dl
 EP0aOYDx+ntrJAh6A4xe4jkQ=
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-4bb8ae35aeaso1951585e9.3
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 13:49:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796334546; x=1796939346;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FVNxsOXMJQj5bdEm7pndBmUZtdT30pSR+UA5qQRd+Es=;
 b=EWxxMcoYF3JUcrqcCMsSp1OvLChqDGCzAjtMvjNnFKyeZgMOVi17NyNHSEi9n5Zxh6
 AI03RS9LYjefWfSYyJNW/88T8wHr+EbjZJQ8CZHSWVPH7FaFG/dEZ5Aj++sa+q9TLTgE
 C+1cLNLpHgKp9KYAISHMAYR9INY13e5a/GMA+xJDT4gtXz0el5ngeQ6tkts3YEwH6RTd
 2Zxp71PGlPHkSDatKoeGVDy1bgVy88zBMNkA9g6uyQSokNXeS8WwIpyMRL4DM09iyxRC
 q9zxpW18Jt+sqUAO4svDXUVER0IOAxuyRCRwBFB5bskALk1ZmULTIsgeTYUmrLxVG80A
 U1nA==
X-Gm-Message-State: APuU4Z/2A2CYz5RifXreXZUWVrWgfsq2KVj7bDLLb/onyKyofiF2tqe/
 25qCNrb5fKYpS2Q+O06lzudq3Fb4hRScpbjogYWohQ8DsTujn9D0nQrqqhMfWs1RziMBFuhkSMd
 4gnXnhrXiNUM9XcR8KbsRNeFkJ+bUavtLmIlhfpUKuAGGHXwxSIfuVELhwJARAfKVriyNWkgfdF
 dVUv2OP7wstg==
X-Gm-Gg: AZFdTZfvGrY72oajDS++IsqxfYuNHMdvS3U5yJSepQIu6+8rhFFpHNYkWOE+0HiXhwX
 QE7zvSgO/t/8whzCRbJF3a7S1yS5CSNWwoTWerGOYqQNLFvAZsfcsn7VIArOD8L0CUDElILgEPn
 hLt/9RQuNKm+zRK2mSmWToqRVOQqwSdoW+HCnuWE2VNXroItRe+4tw4jy0u7SOIQaCTeqYjRtkZ
 iZEGwWneZORCpAYATIVYJHWjIumgx7PwsnuagDVXxuFdzBPZD/JaE9YM2pklHOnhcMfp0yc0GtG
 DiDLUEuI6WfC2542kAk/6eEJ2Rlks9+YlkRK/ZFG71Td1Sht37ze2yq9d5ht2cZqsdacDGpZAFk
 lAF7MW1mF2rmX7p9nf3JeHx8lnM6KwPe5m5EJvW1+P0L7sbhNfy2L33SN7akmkZyNPRUOpl3mM6
 qHtnEOOTPynsErAxcNvELo8b/Kus7+TX8GrYsfYx0YHjCwT8r77cltNfUVCZpW7/RL7/vsW4U=
X-Received: by 2002:a05:600c:3b94:b0:4bb:6f41:39be with SMTP id
 5b1f17b1804b1-4bb8880ca3cmr1070313105e9.15.1796334545788; 
 Thu, 03 Dec 2026 13:49:05 -0800 (PST)
X-Received: by 2002:a05:600c:3b94:b0:4bb:6f41:39be with SMTP id
 5b1f17b1804b1-4bb8880ca3cmr1070312995e9.15.1796334545477; 
 Thu, 03 Dec 2026 13:49:05 -0800 (PST)
Received: from ?IPV6:2a02:908:1242:30e0:bd23:fec7:d481:7448?
 ([2a02:908:1242:30e0:bd23:fec7:d481:7448])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe06edeb7sm170541945e9.11.2026.12.03.13.49.04
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 13:49:04 -0800 (PST)
Message-ID: <a17c60dc-ed12-4eaf-ac31-c02412be936c@canonical.com>
Date: Thu, 3 Dec 2026 22:49:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: EFI support for ubifs?
To: Michael Lawnick <michael.lawnick@nokia.com>,
 Kyungmin Park <kmpark@infradead.org>, Heiko Schocher <hs@nabladev.com>
Cc: u-boot@lists.u-boot-project.org, Peter Robinson <pbrobinson@gmail.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
References: <a898b98a-10e4-435b-a9ba-7e4955f3529c@nokia.com>
 <CALeDE9M24jHTH6RugU32D_oo4nRvD+Q82dhQ59eKE+AA0g8zNw@mail.gmail.com>
Content-Language: en-US
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
In-Reply-To: <CALeDE9M24jHTH6RugU32D_oo4nRvD+Q82dhQ59eKE+AA0g8zNw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 15:02, Peter Robinson wrote:
> 
> 
> On Thu, 3 Dec 2026 at 13:20, Michael Lawnick <michael.lawnick@nokia.com 
> <mailto:michael.lawnick@nokia.com>> wrote:
> 
>     Hi,
> 
>     is there existing or someone working on EFI support for ubifs?
> 
>     We are using EFI_SIMPLE_FILE_SYSTEM_PROTOCOL which is currently mapped
>     to ext4 on U-Boot startup. In future we might need to boot from ubifs.
> 
> 
> Actually I believe it's actually VFAT, that's the only filesystem that 
> is mandated by UEFI.

U-Boot's UEFI implementation works fine with ext4 and fat.

I don't think anything is missing in the UEFI part of U-Boot for using 
the UBI file-system. Zhe UBI file-system needs to be corrected.

# Why doesn't it work

The EFI sub-system does not install a simple file system protocol on the 
UBI partition device because fs_set_blk_dev_with_part() fails. 
ubifs_set_blk_dev() does not accept a non-NULL rbdd parameter. It 
further fails during cmd_ubifs_mount() becuase ubifs_mounted is set too 
late.

blk_get_device_part_str() fails to fill parameter desc for UBI devices. 
So even with the load and bootefi commands you cannot boot any EFI binary.

In the eficonfig command, the directory is read. This fails due to an 
illegal free() in the ubifs driver.

# What needs to change

ubifs_set_blk_dev() needs to be changed to accept a non-NULL block 
descriptor (rbdd).

cmd_ubifs_mount() needs to be changed to set ubifs_mounted before 
uboot_ubifs_mount() and reset it on failure.

blk_get_device_part_str() must fill desc.

The illegal free() must be resolved.

Best regards

Heinrich

===

For testing I built qemu-riscv64_smode_defconfig with

CONFIG_CMD_LSBLK=y
CONFIG_CMD_MTD=y
CONFIG_CMD_MTDPARTS=y
CONFIG_CMD_UBI=y
CONFIG_SYS_FLASH_CFI_WIDTH_32BIT=y
CONFIG_FLASH_CFI_MTD=y
CONFIG_UBI_BLOCK=y

and executed the following:

# Create ubifs volume
mkfs.ubifs -r ./ubifs/ -m 1 -e 262016 -c 112 -o ubifs.img

# Create config file
cat > ubinize.cfg << EOF
[ubifs]
mode=ubi
image=ubifs.img
vol_id=0
vol_size=28MiB
vol_type=dynamic
vol_name=rootfs
EOF

# Generate UBI image
ubinize -o data.ubi -m 1 -p 256KiB -s 1 -O 64 ubinize.cfg

# Adjust to required flash size
truncate -s 32M data.ubi

# Launch U-Boot
qemu-system-riscv64 \
   -machine virt,acpi=off,aia=aplic-imsic \
   -cpu rva23s64 \
   -m 4G -smp cpus=2 \
   -nographic \
   -kernel u-boot \
   -netdev user,id=net0 \
   -device virtio-net-device,netdev=net0 \
   -device virtio-rng-pci \
   -bios /usr/lib/riscv64-linux-gnu/opensbi/generic/fw_dynamic.bin \
   -drive if=pflash,format=raw,unit=1,file=data.ubi

# In U-Boot
uib part nor1
ubifsmount ubi0:rootfs
ubifsls
ls ubi 0:1

Best regards

Heinrich
