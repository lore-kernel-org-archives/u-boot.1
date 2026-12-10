Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85629606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 21:54:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vQ/DBzEn;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=e8p0AoO0
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CE77060B71;
	Thu, 10 Dec 2026 21:54:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 45ChhtbPEJ95; Thu, 10 Dec 2026 21:54:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4C60C60B1C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796939680;
	b=hVDnh5n4CCNdDNn2WjvbuP4ohS47yDl4DDToN/CBmJcRbNeOzJJi/8a26mvKK6Ig6tdV
	 d6rMITT3YzxOaTEwfGXY19pKYUPS4oOoh3bnA9bw7HOaJ59S1oSGThtBIOK+aAFj/E5qJ
	 C0VIMZ+dMxYFKK8Ve/G7KlGcR3PzvJyvbX0H4HGAosMoetimeV0mjk+6bHftXEayOyNIf
	 jkk6ihOXgt96vuCBGN+kAb6n/g+KV1Sfg7Xo/9rda+Fqj3LyFXtC5buhBpcO9m8F6U9cn
	 hCF+KxX7uGepQ4aMnc6+IQh86sVVeH/AP3l+RPXUJxUAI54iBR6aQXnUglakEBAyc4g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796939680;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=T/GfUQ7ZXU1YIgix4UFMOvjRPDeOrjnrZTTubR7urv0=;
	b=HLCkzkuVl3NN7X2gLlPe7VO+PX1Zq6AFkz2sVYLfi9PfEFhEg8OIx9bvskM1ATYLMBJp
	 91NNdOopYs+2hMBGv7eCcok1cbeZ69aocqNLKfh79eo/RpjKfDLjl3Xb7rlYJWuAslyP8
	 rZN89ZIUsVtusC/jRiPt03csxSBYS7HzwzQH1vG5WO5XgwSRdJL+7pbtQqOT/tIEqvaEV
	 RbeJ5uc8T3tDDyo1a8O3m0Xnn2Fh5P9n9gbMnTBAzkZNY0xa1m4oKyZNCDbpkSxAtVZr4
	 VnieZn/uDdBLcBy5Yum5x3f22uAFbJjcX+JUIBGhX7vjgFpirHqt2WPtVgZNPr92w/w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796939680;
	bh=T/GfUQ7ZXU1YIgix4UFMOvjRPDeOrjnrZTTubR7urv0=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=vQ/DBzEnGphHHWHhKnYACZLoeUXiVHpIFI6N+iOrwjqFeSAy99SRrPz2pz04hRgkW
	 Ry2PFDId0jiAUABOle4b8qm4IgNJnolwNuoQutS45WopcknAYibw8IGPpveg8y8njt
	 0Ii0E9Qdfrags6i8ZmRsmx8zjCop20qQI50x+HdSFvYdSFY/TmBjgvNKVFdNbg13eo
	 CanIv/vP1YtPH9YPgI0Zb0HWn1XGRcmR3f74dz79KdFxmQ+ufTGpV7FNVduYI7VaZx
	 5FmWUTWx9DEIEVbeYq+P2ZhN9IOwmbpe6pmlxWVQkhSVD0s7Ah8NsGZNg4ZKcS4PbQ
	 Rvo1xO6U/bWHg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4C60C60B1C;
	Thu, 10 Dec 2026 21:54:40 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C06A22FF
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 21:54:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A675740A95
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 21:54:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mp7auikN3tGT for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 21:54:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7015B40CD9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=185.125.25.10
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.25.10;
 helo=smtp-190a.mail.infomaniak.ch; envelope-from=foss+uboot@0leil.net;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net
 header.a=rsa-sha256 header.s=20231125 header.b=e8p0AoO0
Received: from smtp-190a.mail.infomaniak.ch (smtp-190a.mail.infomaniak.ch
 [185.125.25.10])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7015B40CD9
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 21:54:33 +0000 (UTC)
Received: from smtp-4-0001.mail.infomaniak.ch (unknown
 [IPv6:2001:1600:7:10::a6c])
 by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jlmh64ctlz3Lj;
 Thu, 10 Dec 2026 22:54:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796939670;
 bh=T/GfUQ7ZXU1YIgix4UFMOvjRPDeOrjnrZTTubR7urv0=;
 h=From:Subject:Date:To:Cc:From;
 b=e8p0AoO070at0NJeCnhseUmBkFmC1RXtaioUba69P6CG0wGGHtbgr6E3eYjTA71sf
 60leSGUassmPFX8/QiURNMlhwGUlU9e5GXypeix4jTsZ5f6T5tIB2+ocNG6cWTmIC2
 7vhxV7fsU+bDi1c6n3JpffsiL9Jgf8EEXVYeIwbWG43DzoUs9IBVwqFzejkxoGXcGy
 Zxzb9gOc2gp3QQKvW7D2+rQ49gN+5NwAqCU9wxewo12gxCHII/cNdyPRuQRYqllbHY
 IgqrAdp/n72h81Q6rmkfLIORQRJwfNA3nZ0EpFkt1KZZ98jtY5USHtpHr+ucvB/2Jt
 PLz6RM/vzzcSQ==
Received: from unknown by smtp-4-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jlmh3624vzZpc; Thu, 10 Dec 2026 22:54:27 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Subject: [PATCH v3 0/5] fix build on engine-less OpenSSL
 versions/configurations
Date: Thu, 10 Dec 2026 22:54:18 +0100
Message-Id: <20261210-openssl-no-engine-v3-0-8c7778864ed3@cherry.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/23OTQqDMBQE4KuEt25Kflo1rnqP0kVMnppSoiQ2V
 MS7l+jGhcuB4ZtZIGJwGKEmCwRMLrrBQ03khYDpte+QOgs1AcFEwbm40WFEH+OH+oGi75xHKio
 tTWO1Kos7XAiMAVv328zna8/x27zRTBnKjd7FaQjzNpp47u2+YPLET5wy2rSlEpW2imnzMD2GM
 F8tQvaTOApnD5PIgpKWWdlyVRVHYV3XP/lU5hEGAQAA
X-Change-ID: 20261124-openssl-no-engine-28a3cbda9765
To: Philippe Reynes <philippe.reynes@softathome.com>, 
 u-boot@lists.u-boot-project.org
Cc: Eddie Kovsky <ekovsky@redhat.com>, 
 Sebastian Andrzej Siewior <sebastian@breakpoint.cc>, 
 Enric Balletbo i Serra <eballetb@redhat.com>, 
 Mark Kettenis <mark.kettenis@xs4all.nl>, Tom Rini <trini@konsulko.com>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Marek Vasut <marex@nabladev.com>, 
 =?utf-8?q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>
X-Mailer: b4 0.17-dev
X-Infomaniak-Routing: alpha
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This fixes build issues on OpenSSL 4.x and later, and on some OpenSSL
3.x-based distros that did some tricks to "disable" engine support
(Fedora 41 to 44). It disables engine support wherever unsupported, and
fails hard if a user requests an engine through mkimage when it's built
without support for it.

This has been reported in multiple places already and patches have been
offered[1][2][3]. I was not happy with them, so here's my stab at it.

OpenEmbedded carries[4] a patch from our mailing list. With more and
more distros switching to OpenSSL 4.x, I'm expecting we'll get more
people to complain about this in the near future. Note that this doesn't
add support for OpenSSL providers as that's orthogonal to fixing build
issues. OpenSSL provider support will be added later on.

If your distro supports building against OpenSSL with engine support,
this series should not change anything. If it does, please report ASAP.

I particularly dislike my (ab)use of the binman test suite to validate
mkimage works as expected, regardless of engine support. I've taken this
shortcut because we already have a proper signing infrastructure in the
binman test suite and I wouldn't know where to start for handling this
in the mkimage test suite instead. If anyone has a better idea, please
tell :)

I didn't test on FreeBSD as I've booted it for the first time in a VM
today but buildman fails at finding a toolchain for building sandbox and
I have no clue how to fix that. Tom, maybe you can help here?

The changes made to lib/rsa/rsa-sign.c actually are only reachable in a
few scenario:
- fit_image_add_verification_data or fit_config_add_verification_data is
  called,
  - only called with mkimage -f / -F with signature nodes in the fit, or
  - with mkimage -fauto -g, or
  - with mkimage -fauto-conf -g -o <algo>,
  When the requested algo is RSA.
- crypto_algos->add_verify_data() is called,
  - only called with mkimage -f/-F -K, or
  - with fdt_add_pubkey -a <algo>, or
  - with fdt_add_pubkey without a -a argument,
  When the requested algo is RSA.

A manual search was done to identify which tests exercise these paths.
I found:
- All tests in test/py/tests/test_vboot.py (we could remove the ecdsa
  ones as it doesn't exercise anything in lib/rsa),
- test_fit_kernel_load, test_fit_kernel_fdt_load,
  test_fit_kernel_fdt_ramdisk_load, test_fit_loadables_load,
  test_fit_compressed_images_load, test_fit_no_kernel_load from
  test/py/tests/test_fit.py,
- All tests in test/py/tests/test_fit_auto_signed.py,
- All tests in test/py/tests/test_fit_verity_sign.py,
- The following binman tests: testFitSignEncryptEngine,
  testFitSignKeydir, testFitSignKeyNotFound,
  testFitSignMultipleKeyPaths, testFitSignNoSignatureNodes,
  testFitSignSimple, testKeyNameHintIsPathSimpleFit,
  testKeyNameHintIsPathSplPubkeyDtb, testPreLoadEncryptedFit,
  testSignExactFIT, testSignMissingMkimage, testSignNonFit,
  testSignSimple, testSimpleFitEncryptedData,
  testSimpleFitEncryptedDataKeydir,
  testSimpleFitEncryptedDataMissingKey, testSplPubkeyDtb.
- For engine tests, the following binman tests: testFitSignEngineSimple,
  testFitSignPKCS11Object, testFitSignPKCS11Simple must work on OpenSSL
  versions where engines are supported. Otherwise, they must be skipped
  and the newly added testFitSignEngineNotSupp must pass.
Having had bad experiences in the past with running various U-Boot test
suites on Fedora, I decided to limit the tests to those to avoid having
to debug too much the test suite itself.

Results (see below for the test setup and instructions):
- No engine test passes on Debian Buster. Not a regression.
- No PKCS11 engine test pass on Debian Forky. No PKCS11 engine available
  anymore, libengine-pkcs11-openssl is now actually only a provider. Not
  a regression.
- testFitSignEngineSimple fails/segfaults on Debian Bullseye. Not a
  regression.
- testFitSignPKCS11Object and testFitSignPKCS11Simple fail on Alpine,
  very likely due to a misconfiguration of pkcs11/p11/openssl as simple
  openssl commands fail. Not a regression.
- OpenSSL 1.x with engine is essentially tested with Debian Bullseye,
- OpenSSL 3.x without engine is essentially tested with Fedora 44
  without openssl-devel-engine package,
- OpenSSL 4.x (no engine support) is essentially tested with Ubuntu
  26.10 and Fedora 45,
- LibreSSL (OpenSSL 1.x "compatible" API, without engine support) is
  essentially tested with OpenSUSE Leap 16.1 with
  libressl/libressl-devel packages installed,
- All other setups essentially validate OpenSSL 3.x with engine support,

Here come the setup and test instructions.

You must apply the following diff to avoid running all Python tests in
test/py/tests/:
 diff --git a/test/py/test.py b/test/py/test.py
 index 7c477903d6b3..cc60874cf7f1 100755
 --- a/test/py/test.py
 +++ b/test/py/test.py
 @@ -14,7 +14,7 @@ import pytest
  
  if __name__ == '__main__':
      # argv; py.test test_directory_name user-supplied-arguments
 -    args = [os.path.dirname(__file__) + '/tests']
 +    args = []
      args.extend(sys.argv)
  
      # Use short format by default

Container setup for Debian Buster, Bullseye, Bookworm, Trixie, Forky and
Ubuntu 22.04, 24.04, 26.04 and 26.10:
podman run -it --rm --security-opt label=disable --userns=keep-id \
	-w $PWD -v $PWD:$PWD:O --pull=newer <debian|ubuntu>:<version>
 # For Debian Buster and Bullseye:
podman exec -it --user root -l \
	sed -i 's#http://deb\.debian\.org#http://archive.debian.org#' \
	/etc/apt/sources.list
 # For Debian Buster: remove package versions for setuptools, filelock,
 # pytest, coverage, importlib_resource, jsonschema, yamllint in all
 # requirements.txt
 # For Debian Bullseye and Ubuntu 22.04: remove package version for
 # filelock from all requirements.txt
podman exec -it --user root -l sh -c ' \
	export DEBIAN_FRONTEND=noninteractive; \
	apt-get update && apt-get install -y \
		build-essential \
		make \
		python3-pip \
		python3-virtualenv \
		python3-venv \
		bison \
		flex \
		diffutils \
		swig \
		python3-dev \
		perl \
		libssl-dev \
		softhsm2 \
		python3-coverage \
		libengine-pkcs11-openssl \
		python3-setuptools \
		python3-pyelftools \
		gnutls-dev \
		efitools \
		device-tree-compiler \
		cryptsetup-bin'
 # For all Debian, and Ubuntu 22.04, 24.04 and 26.04
export ENGINE=1
 # For Ubuntu 26.10
export ENGINE=0

Container setup for ArchLinux:
podman run -it --rm --security-opt label=disable --userns=keep-id \
	-w $PWD -v $PWD:$PWD:O --pull=newer archlinux:latest
podman exec -it --user root -l sh -c 'pacman -Syu \
	       gcc \
	       make \
	       python-pip \
	       python-virtualenv \
	       bison \
	       flex \
	       diffutils \
	       swig \
	       perl \
	       softhsm \
	       python-coverage \
	       libp11 \
	       python-setuptools \
	       python-pyelftools \
	       gnutls \
	       efitools \
	       dtc \
	       cryptsetup \
	       openssl \
	       bash'
export ENGINE=0

Container setup for Fedora 44 (without engine support) and 45:
podman run -it --rm --security-opt label=disable --userns=keep-id \
	-w $PWD -v $PWD:$PWD:O --pull=newer fedora:<version>
podman exec -it --user root --latest dnf install -y \
	       gcc \
	       make \
	       python3-pip \
	       python3-virtualenv \
	       bison \
	       flex \
	       cmp \
	       swig \
	       python3-devel \
	       gnutls-devel \
	       perl \
	       openssl \
	       softhsm2-util \
	       python3-coverage \
	       openssl-devel \
	       pkcs11-tool \
	       openssl-pkcs11 \
	       efitools \
	       dtc \
	       veritysetup
export ENGINE=0

Container setup for Fedora 44 (with engine support):
 # YOU MUST START WITH A FRESH CONTAINER, DO NOT REUSE THE ONE ABOVE
podman run -it --rm --security-opt label=disable --userns=keep-id \
	-w $PWD -v $PWD:$PWD:O --pull=newer fedora:44
podman exec -it --user root --latest dnf install -y \
	       gcc \
	       make \
	       python3-pip \
	       python3-virtualenv \
	       bison \
	       flex \
	       cmp \
	       swig \
	       python3-devel \
	       gnutls-devel \
	       perl \
	       openssl \
	       softhsm2-util \
	       python3-coverage \
	       openssl-devel \
	       pkcs11-tool \
	       openssl-pkcs11 \
	       efitools \
	       dtc \
	       veritysetup\
	       openssl-devel-engine
export ENGINE=1

Container setup for OpenSUSE Leap 16.1:
podman run -it --rm --security-opt label=disable --userns=keep-id \
	-w $PWD -v $PWD:$PWD:O --pull=newer opensuse/leap:16.1
podman exec -it --user root --latest zypper install \
	       gcc \
	       make \
	       python3-pip \
	       python3-virtualenv \
	       bison \
	       flex \
	       swig \
	       python3-devel \
	       gnutls-devel \
	       perl \
	       openssl \
	       python3-coverage \
	       openssl-devel \
	       openssl-pkcs11 \
	       efitools \
	       dtc \
	       veritysetup \
	       diffutils \
	       find \
	       softhsm \
	       openssl-engine-libp11
export ENGINE=1

Container setup for OpenSUSE Leap 16.1 with LibreSSL:
podman run -it --rm --security-opt label=disable --userns=keep-id \
	-w $PWD -v $PWD:$PWD:O --pull=newer opensuse/leap:16.1
podman exec -it --user root --latest zypper install \
	       gcc \
	       make \
	       python3-pip \
	       python3-virtualenv \
	       bison \
	       flex \
	       swig \
	       python3-devel \
	       gnutls-devel \
	       perl \
	       python3-coverage \
	       libressl-devel \
	       libressl \
	       efitools \
	       dtc \
	       veritysetup \
	       diffutils \
	       find \
	       softhsm
podman exec -it --user root --latest sed -i 's/^countryName_min.*//' /etc/libressl/openssl.cnf
podman exec -it --user root --latest sed -i 's/^countryName_max.*//' /etc/libressl/openssl.cnf
podman exec -it --user root --latest sed -i 's/^commonName_max.*//' /etc/libressl/openssl.cnf
podman exec -it --user root --latest sed -i 's/^emailAddress_max.*//' /etc/libressl/openssl.cnf
podman exec -it --user root --latest sed -i 's/^countryName.*/countryName = US/' /etc/libressl/openssl.cnf
podman exec -it --user root --latest sed -i 's/^\[ req_distinguished_name/prompt = no\n\[ req_distinguished_name/' /etc/libressl/openssl.cnf
export ENGINE=0

Container setup for Alpine 3.24.4:
podman run -it --rm --security-opt label=disable --userns=keep-id \
	-w $PWD -v $PWD:$PWD:O --pull=newer alpine:3.24.4
podman exec -it --user root -l sh -c 'apk add \
	       bash \
	       bc \
	       bison \
	       dtc \
	       flex \
	       gawk \
	       gnutls-dev \
	       linux-headers \
	       ncurses-dev \
	       openssl-dev \
	       perl \
	       py3-elftools \
	       py3-setuptools \
	       python3-dev \
	       swig \
	       util-linux-dev \
	       openssl \
	       alpine-sdk \
	       efitools \
	       cryptsetup \
	       softhsm \
	       libp11'
export ENGINE=1

Test script:
podman exec --env ENGINE="$ENGINE" -it -l bash -c '\
	export OPENSSL_ENABLE_SHA1_SIGNATURES="1"; \
	cat /etc/os-release; \
	set -eux; \
	! command -v mkimage; \
	! command -v fdt_add_pubkey; \
	openssl version; \
	python3 -m venv /tmp/venv; \
	. /tmp/venv/bin/activate; \
	pip install \
		-r test/py/requirements.txt \
		-r tools/binman/requirements.txt \
		-r tools/buildman/requirements.txt \
		-r tools/u_boot_pylib/requirements.txt \
		-r scripts/dtc/pylibfdt/requirements.txt; \
	pip install pytest-error-for-skips; \
	export UBOOT_TRAVIS_BUILD_DIR=/tmp/tools-only; \
	export PYTHONPATH="${UBOOT_TRAVIS_BUILD_DIR}/scripts/dtc/pylibfdt"; \
	export PATH="${UBOOT_TRAVIS_BUILD_DIR}/scripts/dtc:${PATH}"; \
	./tools/buildman/buildman -T0 -o ${UBOOT_TRAVIS_BUILD_DIR} -w -W --board tools-only; \
	export TOOLPATH="--toolpath ${UBOOT_TRAVIS_BUILD_DIR}/tools --toolpath /opt/coreboot"; \
	./test/py/test.py --bd sandbox --build --error-for-skips \
		test/py/tests/test_vboot.py \
		test/py/tests/test_fit.py::TestFitImage::test_fit_kernel_load \
		test/py/tests/test_fit.py::TestFitImage::test_fit_kernel_fdt_load \
		test/py/tests/test_fit.py::TestFitImage::test_fit_kernel_fdt_ramdisk_load \
		test/py/tests/test_fit.py::TestFitImage::test_fit_loadables_load \
		test/py/tests/test_fit.py::TestFitImage::test_fit_compressed_images_load \
		test/py/tests/test_fit.py::TestFitImage::test_fit_no_kernel_load \
		test/py/tests/test_fit_auto_signed.py \
		test/py/tests/test_fit_verity_sign.py; \
	for test in \
		testFitSignEncryptEngine \
		testFitSignKeydir \
		testFitSignKeyNotFound \
		testFitSignMultipleKeyPaths \
		testFitSignNoSignatureNodes \
		testFitSignSimple \
		testKeyNameHintIsPathSimpleFit \
		testKeyNameHintIsPathSplPubkeyDtb \
		testPreLoadEncryptedFit \
		testSignExactFIT \
		testSignMissingMkimage \
		testSignNonFit \
		testSignSimple \
		testSimpleFitEncryptedData \
		testSimpleFitEncryptedDataKeydir \
		testSimpleFitEncryptedDataMissingKey \
		testSplPubkeyDtb; \
	do \
		./tools/binman/binman ${TOOLPATH} -v 2 test $test; \
	done; \
	echo "Checking testFitSignEngineNotSupp" \;
	OUTPUT=$(./tools/binman/binman ${TOOLPATH} -v 2 test testFitSignEngineNotSupp); \
	echo "$OUTPUT"; \
	if [ "$ENGINE" = "0" ]; then \
		if echo "$OUTPUT" | grep -q -E "^SKIP: "; then \
			false; \
		fi; \
	fi; \
	for test in \
		testFitSignEngineSimple \
		testFitSignPKCS11Object \
		testFitSignPKCS11Simple; \
	do \
		echo "Checking $test" \;
		OUTPUT=$(./tools/binman/binman ${TOOLPATH} -v 2 test $test); \
		echo "$OUTPUT"; \
		if [ "$ENGINE" = "1" ]; then \
			if echo "$OUTPUT" | grep -q -E "^SKIP: "; then \
				false; \
			fi; \
		fi; \
	done; \
	echo "SUCCESS!!!!!"; \
	'

[1] https://lore.kernel.org/u-boot/20261029201348.730274-1-ekovsky@redhat.com/
[2] https://lore.kernel.org/u-boot/20260615160718.94366-1-heinrich.schuchardt@canonical.com/
[3] https://lore.kernel.org/u-boot/20261110-rsa-no-engine-v1-1-8dfdd9e5dd7f@gmail.com/
[4] https://git.openembedded.org/openembedded-core/tree/meta/recipes-bsp/u-boot/files/0001-Add-support-for-OpenSSL-Provider-API.patch

Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
Changes in v3:
- removed check of OPENSSL_NO_DEPRECATED_3_0 to identify engine support,
- moved OPENSSL_API_COMPAT and OPENSSL_SUPPRESS_DEPRECATED before header
  include,
- removed unused "data" variable assignment in testFitSignEngineNotSupp,
- Link to v2: https://patch.msgid.link/20261204-openssl-no-engine-v2-0-b93d0d3f1986@cherry.de

Changes in v2:
- moved ifdefery to detect engine support into its own header, to avoid
  a comment asking to sync the ifdefery between lib/rsa/rsa-sign.c and
  tools/binman/test/openssl-engine-supported.c,
- removed check on openssl-engine-supported
  tools/binman/test/Makefile to know if we should compile
  dummy-rsa-engine shlib or make a stub,
- added patch to make dummy-rsa-engine.c shlib a stub based on engine
  support, by using #ifdef instead of Makefile logic,
- Link to v1: https://patch.msgid.link/20261203-openssl-no-engine-v1-0-bf7928ad90ac@cherry.de

---
Quentin Schulz (5):
      lib: aes: remove unneeded OpenSSL engine header file include
      lib: rsa: drop support for engines when OpenSSL doesn't support them
      binman: test: dummy-rsa-engine: make a stub if engines aren't supported
      binman: test: only run OpenSSL engine tests when engines are supported
      binman: test: mkimage without engine support must fail when requested to use one

 include/u-boot/openssl-engine.h              | 11 +++++
 lib/aes/aes-encrypt.c                        |  1 -
 lib/rsa/rsa-sign.c                           | 21 +++++++-
 tools/binman/ftest.py                        | 72 +++++++++++++++++++++++++++-
 tools/binman/test/Makefile                   |  5 +-
 tools/binman/test/fit/dummy-rsa-engine.c     |  6 ++-
 tools/binman/test/openssl-engine-supported.c | 11 +++++
 7 files changed, 121 insertions(+), 6 deletions(-)
---
base-commit: 3257d2b37be49c8570b31c0f56adfef15671f76b
base-tree: https://git.u-boot-project.org/u-boot/u-boot.git main
change-id: 20261124-openssl-no-engine-28a3cbda9765

Best regards,
--  
Quentin Schulz <quentin.schulz@cherry.de>

