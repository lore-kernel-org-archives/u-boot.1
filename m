Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7586606A6AC
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 17:41:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ooesdLMh;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=HCvTMkxK
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B377F822B5;
	Thu, 17 Dec 2026 17:41:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ul9CEqkcEznE; Thu, 17 Dec 2026 17:41:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 680D8822B6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797529263;
	b=SPu2D99GCe0riM1tBUPZmvNom92Telod6rLPvgy+spytKAsCw43tMeXncpNtwRrKIAot
	 RgNShDyLnV872B7iA2yQGhwPETJpRAeQ1yIsCfWsT6eeIPA8wlixPqobxah96870gjIkO
	 iS8Q0ZMClNnLxy0D9BjWJ28hHAT5NN75TJgHoRuCPGS4qoVx3ZkCJplCRRAuqJxdJW8Bg
	 e8QeE9M4Fopy87cZuEj0xYbbZCld3WFACUJ3IoDDxg8nQAMwEYHGn6F5mPwNFeAM3pBeC
	 zTVx3Pb1MqCpul4wL59M7zK1bfQuRIzN5F0plq1I+7TuOTq/yttBevxOo6dkAAnciyg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797529263;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=1KHx3JuNvXfn/M5SqM168AUeFtQIHE+T+AK6/5ugxFs=;
	b=p+cfBvBW3B9maC54ex9GAuqhwbMq4T/3dqkbVehi+wwZ0iXtx9JfuhjubVtpKGvKATzq
	 LnWwIZlbW1W2I63kJTGBM/Ij9CFgrvsOkgYWOuYHaxdZ1XqnHHayEAz09yWwujUrKvfrP
	 C0AE28+JBIigHnbw5VVDqOS7MXA48yQBWBtuwJ5omha4Ew4J59byXjHlwT8x6jBlkI3FQ
	 Ido0MQNCzweA7d9nUJQDwUsuJ5LL9SgzXk84kMQYw/p+2OziK9rlrGItKKAubOLwQUsbm
	 m0ukMCiiYhPkxGQyLQHDpWkeKhA7wvKGYha9G1z5Wh0r5/hES12POK3PuulaDyUt2tA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797529263;
	bh=1KHx3JuNvXfn/M5SqM168AUeFtQIHE+T+AK6/5ugxFs=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ooesdLMhoI06/ewWjZx4cbrbUE4zOq+9oXZRPQ4kNeufN5z+0M7rkoOCYfEKII8Bs
	 0P0VMvBOAz/gprCEBrZYKD99tYlMAqUkytTFcgn+dIYrkSXX3Zyk20l+ZiWBwi4H7C
	 EnQjSsB3HZPWK9Ut/oiAnSHDaUlbABjul9oGuAys49ARS6p4hI5aT+X3oF7ncVFDMM
	 fKG8bjp0PlSy0/dyOwybeTmCqMLI0J2YapRr2FRF1WfeVH7kZ7dPkHw4rv/gf1ebat
	 bPr27RydUtDsep/mI1IbH7R2W/buFpZlw8IRqE517qgjwg7xoX7tFW0ZlmWhfRu/K1
	 8tOdDvUztAxjg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 680D8822B6;
	Thu, 17 Dec 2026 17:41:03 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 09903D3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:40:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EF64F4020B
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:40:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yek_v2KUdZWY for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 17:40:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4040C4015E
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:1600:19:e38::1908"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:1600:19:e38::1908; helo=smtp-1908.mail.infomaniak.ch;
 envelope-from=foss+uboot@0leil.net; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256
 header.s=20231125 header.b=HCvTMkxK
Received: from smtp-1908.mail.infomaniak.ch (smtp-1908.mail.infomaniak.ch
 [IPv6:2001:1600:19:e38::1908])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4040C4015E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:40:53 +0000 (UTC)
Received: from smtp-3-0000.mail.infomaniak.ch (smtp-3-0000.mail.infomaniak.ch
 [10.4.36.107])
 by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jqyk93Gggz1Cgx;
 Thu, 17 Dec 2026 18:40:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1797529249;
 bh=1KHx3JuNvXfn/M5SqM168AUeFtQIHE+T+AK6/5ugxFs=;
 h=From:Subject:Date:To:Cc:From;
 b=HCvTMkxKGyUOU6YRXOwTCaah+vwEuD4m4rUMtacLx5MZv4WNmrFyWxvte6VodL51E
 H0cbDZxlAG3wtMYsp1CuHHGuD+ojvmsZaf3IanmUx8RCEdJ1pJIt9p8+iiQGZyETF7
 06hNsT8QnOd/VJJrLeiX0VIR6p3xxCMQSHPV6J9ny1we2COuKyrZ/e7GnbHQ3U/0vH
 GKV+CcWro5VD539d8v6ex6ivWlw7CCOpIDKdDNeg708YBV1Gp9yH4dQznGE3n+gqd6
 CsKQdKCmS5pQeZAweVHAGbdbPuvinNDqsfugos+r/vkU6RPSY8dZMBh2N4QuXmNzSo
 ac0fdfms4WKfw==
Received: from unknown by smtp-3-0000.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jqyk723SqzchC; Thu, 17 Dec 2026 18:40:47 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Subject: [PATCH next RFC 0/7] rsa: add support for OpenSSL providers
Date: Thu, 17 Dec 2026 18:40:25 +0100
Message-Id: <20261217-openssl-providers-v1-0-c507643fc201@cherry.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/y2MQQqDMBBFrxJmbcBEDDbbQg/QbXHR6thOKUmci
 SKIdy/Wbt9//60gyIQCXq3AOJNQDOCVKRR0r3t4oqYevAJbWmdsWemYMIh8dOI4U48suqnrkzN
 D4ypnoFCQGAdafs0bBFzyDq+XM7THKNPjjV3eq3+dcZxIKB+fdtu+hHxxa5cAAAA=
X-Change-ID: 20261203-openssl-providers-855961f86361
To: u-boot@lists.u-boot-project.org
Cc: Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Tom Rini <trini@konsulko.com>, James Hilliard <james.hilliard1@gmail.com>, 
 Aristo Chen <aristo.chen@canonical.com>, Eddie Kovsky <ekovsky@redhat.com>, 
 Suraj Kakade <suraj.hanumantkakade@amd.com>, Yao Zi <me@ziyao.cc>, 
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, Greg Malysa <malysagreg@gmail.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Johannes Schneider <johannes.schneider@leica-geosystems.com>, 
 =?utf-8?q?Konrad_Vit=C3=A9?= <konrad.vite@cherry.de>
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This depends on:
- https://lore.kernel.org/u-boot/20261210-openssl-no-engine-v3-0-8c7778864ed3@cherry.de/
- https://lore.kernel.org/u-boot/20261209-binman-test-misc-v2-0-1063ff54c402@cherry.de/

TL;DR: support for signing and adding public key with OpenSSL providers
with binman, mkimage, fdt_add_pubkey. Some Ubuntu and Debian distros
segfaults on fdt_add_pubkey from a pkcs11 provider, have had no time to
investigate yet, I assume it is an issue in softhsm2 but have not proved
it. See strace and valgrind at the end of the cover letter.

OpenSSL 3.x has deprecated support for engines for using HSM, in favour
of providers, and OpenSSL 4.x has removed support for engines. If one
wants to sign with HSM, they probably should really start thinking about
using providers. OpenSSL 3.5, the last supported 3.x version, will be
end of life in April 2030 so there's still *some* time to switch. But
let's have U-Boot support providers so that's one fewer hurdle.

Providers are set up and used via the OpenSSL STORE API which also
supports plain files, either explicitly via the file: URI prefix, or if
the URI looks like a path. This is making our life much easier because
it means we can have the same API in U-Boot to handle both signing with
files or providers.

Note that OpenSSL 3.x is perfectly capable of supporting both providers
and engines at the same time, so the implementation takes care of that
by not disabling engine support if provider support is possible. For
OpenSSL versions/setups supporting both, using an engine will still
work, with no change in behavior or API. Once OpenSSL 3.x support can be
dropped, everything related to engines can be removed. We'll still need
to support the case without provider support as that's what LibreSSL
only supports.

This is based on earlier work from Eddie Kovsky and Johannes Schneider
on the mailing list[1][2].

I'm going to use a custom provider for a product of ours and I've got
wind of OpenEmbedded people planning on provider support very soon as
well.

Selection of an OpenSSL provider for signing FIT images generated by
binman is as simple as passing a provider URI via the KEYDIR variable
when building with the root Makefile, or by setting -a keydir when
calling binman directly. The OpenSSL configuration is still expected to
be handled externally, via the OPENSSL_CONF environment variable (and
possibly others, like SOFTHSM2_CONF).

Due to the logic to identify a provider URI over a file path, using the
same argument, the first directory in the path should not contain a
colon. If it does, it needs to be changed to an absolute path, or a
relative path starting with ./ to not confuse the logic. This is a
breaking change, but I believe it outweighs extending the API like we
had to do for supporting engines.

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
  and testFitSignEngineNotSupp must pass.

Having had bad experiences in the past with running various U-Boot test
suites on Fedora, I decided to limit the tests to those to avoid having
to debug too much the test suite itself.

Results (see below for the test setup and instructions):
- No engine test passes on Debian Buster. Not a regression.
  OpenSSL 1.1.1n, no support for providers.
- OpenSSL 1.1.1w on Debian Bullseye, no support for providers.
- testFitSignEngineSimple fails/segfaults on Debian Bullseye. Not a
  regression.
- On Debian Trixie, Ubuntu 26.04, and on Debian Bookworm with
  pkcs11-provider from bookworm-backports, segfault when running
  fdt_add_pubkey with a PKCS11 URI keydir. Signing is fine and
  verifiable with fdt_add_pubkey and the local public key file. See
  notes[3] for strace and valgrind logs, I believe it comes from
  softhsm2 library as the same code built on different distros work just
  fine, but haven't checked yet.
- On Ubuntu 22.04, no pkcs11-provider available. Dummy provider works
  fine.
- No PKCS11 engine test pass on Debian Forky. No PKCS11 engine available
  anymore, libengine-pkcs11-openssl is now actually only a provider. Not
  a regression.
- testFitSignPKCS11Object, testFitSignPKCS11Simple,
  testFitSignPKCS11ProviderObject and testFitSignPKCS11ProviderSimple
  fail on Alpine, very likely due to a misconfiguration of
  pkcs11/p11/openssl as simple openssl commands fail. Not a regression.
  Dummy engine and provider work fine.
- OpenSSL 1.x with engine is essentially tested for regressions with
  Debian Bullseye.
- LibreSSL (OpenSSL 1.x "compatible" API, without engine/provider
  support) is essentially tested with OpenSUSE Leap 16.1 with
  libressl/libressl-devel packages installed,
- All other setups essentially validate OpenSSL 3+ with provider
  support, and validate no regression for engine (provided there is
  support).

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
 # For Debian Bookworm:
podman exec -it --user root -l \
    sed -i 's#Suites: bookworm bookworm-updates#Suites: bookworm bookworm-updates bookworm-backports#' \
    /etc/apt/sources.list.d/debian.sources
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

 # For Debian Buster and Bullseye
export PROVIDER=0
 # For Ubuntu 22.04
export PROVIDER=1
 # For all other Debian and Ubuntu:
podman exec -it --user root -l apt-get install -y pkcs11-provider
export PROVIDER=1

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
	   bash \
	   pkcs11-provider'
export ENGINE=0
export PROVIDER=1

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
	   veritysetup \
	   pkcs11-provider
export ENGINE=0
export PROVIDER=1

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
	   pkcs11-provider \
	   openssl-devel-engine
export ENGINE=1
export PROVIDER=1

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
	   openssl-engine-libp11 \
	   pkcs11-provider
export ENGINE=1
export PROVIDER=1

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
export PROVIDER=0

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
export PROVIDER=1

Test script:
podman exec --env ENGINE="$ENGINE" --env PROVIDER="$PROVIDER" -it -l bash -c '\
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
	for test in \
		testFitSignProviderSimple \
		testFitSignPKCS11ProviderObject \
		testFitSignPKCS11ProviderSimple; \
	do \
		echo "Checking $test" \;
		OUTPUT=$(./tools/binman/binman ${TOOLPATH} -v 2 test $test); \
		echo "$OUTPUT"; \
		if [ "$PROVIDER" = "1" ]; then \
			if echo "$OUTPUT" | grep -q -E "^SKIP: "; then \
				false; \
			fi; \
		fi; \
	done; \
	echo "SUCCESS!!!!!"; \
	'

[3] 
strace /tmp/tools-only/tools/fdt_add_pubkey -a sha256,rsa4096 -k pkcs11:object=prod -n test_key -r conf /tmp/binman.n9cbg9ky/pubkey.dtb
execve("/tmp/tools-only/tools/fdt_add_pubkey", ["/tmp/tools-only/tools/fdt_add_pu"..., "-a", "sha256,rsa4096", "-k", "pkcs11:object=prod", "-n", "test_key", "-r", "conf", "/tmp/binman.n9cbg9ky/pubkey.dtb"], 0x7fff3eb24778 /* 16 vars */) = 0
brk(NULL)                               = 0x558a8fe54000
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7ff56c0df000
access("/etc/ld.so.preload", R_OK)      = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/etc/ld.so.cache", O_RDONLY|O_CLOEXEC) = 3
newfstatat(3, "", {st_mode=S_IFREG|0644, st_size=17595, ...}, AT_EMPTY_PATH) = 0
mmap(NULL, 17595, PROT_READ, MAP_PRIVATE, 3, 0) = 0x7ff56c0da000
close(3)                                = 0
openat(AT_FDCWD, "/lib/x86_64-linux-gnu/libssl.so.3", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
newfstatat(3, "", {st_mode=S_IFREG|0644, st_size=688160, ...}, AT_EMPTY_PATH) = 0
mmap(NULL, 690288, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7ff56c031000
mmap(0x7ff56c050000, 380928, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1f000) = 0x7ff56c050000
mmap(0x7ff56c0ad000, 126976, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x7c000) = 0x7ff56c0ad000
mmap(0x7ff56c0cc000, 57344, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x9a000) = 0x7ff56c0cc000
close(3)                                = 0
openat(AT_FDCWD, "/lib/x86_64-linux-gnu/libcrypto.so.3", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
newfstatat(3, "", {st_mode=S_IFREG|0644, st_size=4742424, ...}, AT_EMPTY_PATH) = 0
mmap(NULL, 4756912, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7ff56bba7000
mmap(0x7ff56bc6c000, 2617344, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xc5000) = 0x7ff56bc6c000
mmap(0x7ff56beeb000, 909312, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x344000) = 0x7ff56beeb000
mmap(0x7ff56bfc9000, 413696, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x421000) = 0x7ff56bfc9000
mmap(0x7ff56c02e000, 9648, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7ff56c02e000
close(3)                                = 0
openat(AT_FDCWD, "/lib/x86_64-linux-gnu/libc.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\20t\2\0\0\0\0\0"..., 832) = 832
pread64(3, "\6\0\0\0\4\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0"..., 784, 64) = 784
newfstatat(3, "", {st_mode=S_IFREG|0755, st_size=1922136, ...}, AT_EMPTY_PATH) = 0
pread64(3, "\6\0\0\0\4\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0"..., 784, 64) = 784
mmap(NULL, 1970000, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7ff56b9c6000
mmap(0x7ff56b9ec000, 1396736, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x26000) = 0x7ff56b9ec000
mmap(0x7ff56bb41000, 339968, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x17b000) = 0x7ff56bb41000
mmap(0x7ff56bb94000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1ce000) = 0x7ff56bb94000
mmap(0x7ff56bb9a000, 53072, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7ff56bb9a000
close(3)                                = 0
mmap(NULL, 12288, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7ff56b9c3000
arch_prctl(ARCH_SET_FS, 0x7ff56b9c3740) = 0
set_tid_address(0x7ff56b9c3a10)         = 48689
set_robust_list(0x7ff56b9c3a20, 24)     = 0
rseq(0x7ff56b9c4060, 0x20, 0, 0x53053053) = 0
mprotect(0x7ff56bb94000, 16384, PROT_READ) = 0
mprotect(0x7ff56bfc9000, 401408, PROT_READ) = 0
mprotect(0x7ff56c0cc000, 40960, PROT_READ) = 0
mprotect(0x558a62d30000, 8192, PROT_READ) = 0
mprotect(0x7ff56c11a000, 8192, PROT_READ) = 0
prlimit64(0, RLIMIT_STACK, NULL, {rlim_cur=8192*1024, rlim_max=RLIM64_INFINITY}) = 0
munmap(0x7ff56c0da000, 17595)           = 0
openat(AT_FDCWD, "/tmp/binman.n9cbg9ky/pubkey.dtb", O_RDWR) = 3
newfstatat(3, "", {st_mode=S_IFREG|0644, st_size=2120, ...}, AT_EMPTY_PATH) = 0
mmap(NULL, 2120, PROT_READ|PROT_WRITE, MAP_SHARED, 3, 0) = 0x7ff56c0de000
getrandom("\x6e\x5d\xe3\x8d\xc1\x75\x18\xca", 8, GRND_NONBLOCK) = 8
brk(NULL)                               = 0x558a8fe54000
brk(0x558a8fe75000)                     = 0x558a8fe75000
futex(0x7ff56c02ddcc, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7ff56c02d824, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7ff56c02de04, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7ff56c02ddc0, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7ff56c02ddb8, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7ff56c02d818, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7ff56c02ddb0, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7ff56c02e084, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7ff56c02d8e8, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7ff56c02dec0, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7ff56c02dda8, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7ff56c02dda0, FUTEX_WAKE_PRIVATE, 2147483647) = 0
openat(AT_FDCWD, "tools/binman/test/fit/openssl_provider.conf", O_RDONLY) = 4
newfstatat(4, "", {st_mode=S_IFREG|0644, st_size=243, ...}, AT_EMPTY_PATH) = 0
read(4, "openssl_conf = openssl_init\n\n[op"..., 4096) = 243
read(4, "", 4096)                       = 0
close(4)                                = 0
futex(0x7ff56c02d5d8, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7ff56c02d634, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7ff56c02dd74, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7ff56c02d5b8, FUTEX_WAKE_PRIVATE, 2147483647) = 0
openat(AT_FDCWD, "/usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so", O_RDONLY|O_CLOEXEC) = 4
read(4, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
newfstatat(4, "", {st_mode=S_IFREG|0644, st_size=381096, ...}, AT_EMPTY_PATH) = 0
mmap(NULL, 383384, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 4, 0) = 0x7ff56b965000
mmap(0x7ff56b971000, 208896, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0xc000) = 0x7ff56b971000
mmap(0x7ff56b9a4000, 90112, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x3f000) = 0x7ff56b9a4000
mmap(0x7ff56b9ba000, 36864, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x54000) = 0x7ff56b9ba000
close(4)                                = 0
mprotect(0x7ff56b9ba000, 20480, PROT_READ) = 0
futex(0x7ff56c02dd98, FUTEX_WAKE_PRIVATE, 2147483647) = 0
newfstatat(AT_FDCWD, "pkcs11:object=prod;type=cert", 0x7ffe5a81cce0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/usr/lib/x86_64-linux-gnu/p11-kit-proxy.so", O_RDONLY|O_CLOEXEC) = 4
read(4, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
newfstatat(4, "", {st_mode=S_IFREG|0644, st_size=1261376, ...}, AT_EMPTY_PATH) = 0
mmap(NULL, 1260808, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 4, 0) = 0x7ff56b831000
mmap(0x7ff56b85c000, 626688, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x2b000) = 0x7ff56b85c000
mmap(0x7ff56b8f5000, 372736, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0xc4000) = 0x7ff56b8f5000
mmap(0x7ff56b950000, 86016, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x11f000) = 0x7ff56b950000
close(4)                                = 0
openat(AT_FDCWD, "/etc/ld.so.cache", O_RDONLY|O_CLOEXEC) = 4
newfstatat(4, "", {st_mode=S_IFREG|0644, st_size=17595, ...}, AT_EMPTY_PATH) = 0
mmap(NULL, 17595, PROT_READ, MAP_PRIVATE, 4, 0) = 0x7ff56b82c000
close(4)                                = 0
openat(AT_FDCWD, "/lib/x86_64-linux-gnu/libffi.so.8", O_RDONLY|O_CLOEXEC) = 4
read(4, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
newfstatat(4, "", {st_mode=S_IFREG|0644, st_size=43480, ...}, AT_EMPTY_PATH) = 0
mmap(NULL, 46696, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 4, 0) = 0x7ff56b820000
mmap(0x7ff56b822000, 24576, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x2000) = 0x7ff56b822000
mmap(0x7ff56b828000, 8192, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x8000) = 0x7ff56b828000
mmap(0x7ff56b82a000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x9000) = 0x7ff56b82a000
close(4)                                = 0
brk(0x558a8fe96000)                     = 0x558a8fe96000
mprotect(0x7ff56b82a000, 4096, PROT_READ) = 0
mprotect(0x7ff56b950000, 45056, PROT_READ) = 0
munmap(0x7ff56b82c000, 17595)           = 0
openat(AT_FDCWD, "/etc/pkcs11/pkcs11.conf", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
getuid()                                = 1000
openat(AT_FDCWD, "/home/qschulz/work/upstream/u-boot/.config/pkcs11/pkcs11.conf", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/home/qschulz/work/upstream/u-boot/.config/pkcs11/modules", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/etc/pkcs11/modules", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/usr/share/p11-kit/modules", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 4
newfstatat(4, "", {st_mode=S_IFDIR|0755, st_size=70, ...}, AT_EMPTY_PATH) = 0
getdents64(4, 0x558a8fe75fd0 /* 4 entries */, 32768) = 128
newfstatat(AT_FDCWD, "/usr/share/p11-kit/modules/.", {st_mode=S_IFDIR|0755, st_size=70, ...}, 0) = 0
newfstatat(AT_FDCWD, "/usr/share/p11-kit/modules/..", {st_mode=S_IFDIR|0755, st_size=14, ...}, 0) = 0
newfstatat(AT_FDCWD, "/usr/share/p11-kit/modules/p11-kit-trust.module", {st_mode=S_IFREG|0644, st_size=902, ...}, 0) = 0
openat(AT_FDCWD, "/usr/share/p11-kit/modules/p11-kit-trust.module", O_RDONLY|O_CLOEXEC) = 5
mmap(NULL, 902, PROT_READ, MAP_PRIVATE, 5, 0) = 0x7ff56c0dd000
munmap(0x7ff56c0dd000, 902)             = 0
close(5)                                = 0
newfstatat(AT_FDCWD, "/usr/share/p11-kit/modules/softhsm2.module", {st_mode=S_IFREG|0644, st_size=171, ...}, 0) = 0
openat(AT_FDCWD, "/usr/share/p11-kit/modules/softhsm2.module", O_RDONLY|O_CLOEXEC) = 5
mmap(NULL, 171, PROT_READ, MAP_PRIVATE, 5, 0) = 0x7ff56c0dd000
munmap(0x7ff56c0dd000, 171)             = 0
close(5)                                = 0
getdents64(4, 0x558a8fe75fd0 /* 0 entries */, 32768) = 0
close(4)                                = 0
openat(AT_FDCWD, "/usr/lib/x86_64-linux-gnu/softhsm/libsofthsm2.so", O_RDONLY|O_CLOEXEC) = 4
read(4, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
newfstatat(4, "", {st_mode=S_IFREG|0644, st_size=891704, ...}, AT_EMPTY_PATH) = 0
mmap(NULL, 894136, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 4, 0) = 0x7ff56b745000
mmap(0x7ff56b75a000, 598016, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x15000) = 0x7ff56b75a000
mmap(0x7ff56b7ec000, 184320, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0xa7000) = 0x7ff56b7ec000
mmap(0x7ff56b819000, 28672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0xd3000) = 0x7ff56b819000
close(4)                                = 0
openat(AT_FDCWD, "/etc/ld.so.cache", O_RDONLY|O_CLOEXEC) = 4
newfstatat(4, "", {st_mode=S_IFREG|0644, st_size=17595, ...}, AT_EMPTY_PATH) = 0
mmap(NULL, 17595, PROT_READ, MAP_PRIVATE, 4, 0) = 0x7ff56b82c000
close(4)                                = 0
openat(AT_FDCWD, "/lib/x86_64-linux-gnu/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = 4
read(4, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
newfstatat(4, "", {st_mode=S_IFREG|0644, st_size=2190440, ...}, AT_EMPTY_PATH) = 0
mmap(NULL, 2201728, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 4, 0) = 0x7ff56b52b000
mmap(0x7ff56b5c4000, 1052672, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x99000) = 0x7ff56b5c4000
mmap(0x7ff56b6c5000, 454656, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x19a000) = 0x7ff56b6c5000
mmap(0x7ff56b734000, 57344, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x209000) = 0x7ff56b734000
mmap(0x7ff56b742000, 10368, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7ff56b742000
close(4)                                = 0
openat(AT_FDCWD, "/lib/x86_64-linux-gnu/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = 4
read(4, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
newfstatat(4, "", {st_mode=S_IFREG|0644, st_size=125312, ...}, AT_EMPTY_PATH) = 0
mmap(NULL, 127688, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 4, 0) = 0x7ff56b50b000
mmap(0x7ff56b50e000, 94208, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x3000) = 0x7ff56b50e000
mmap(0x7ff56b525000, 16384, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x1a000) = 0x7ff56b525000
mmap(0x7ff56b529000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x1d000) = 0x7ff56b529000
close(4)                                = 0
openat(AT_FDCWD, "/lib/x86_64-linux-gnu/libm.so.6", O_RDONLY|O_CLOEXEC) = 4
read(4, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
newfstatat(4, "", {st_mode=S_IFREG|0644, st_size=911904, ...}, AT_EMPTY_PATH) = 0
mmap(NULL, 913680, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 4, 0) = 0x7ff56b42b000
mmap(0x7ff56b43b000, 475136, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x10000) = 0x7ff56b43b000
mmap(0x7ff56b4af000, 368640, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x84000) = 0x7ff56b4af000
mmap(0x7ff56b509000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0xdd000) = 0x7ff56b509000
close(4)                                = 0
mprotect(0x7ff56b509000, 4096, PROT_READ) = 0
mprotect(0x7ff56b529000, 4096, PROT_READ) = 0
mprotect(0x7ff56b734000, 45056, PROT_READ) = 0
mprotect(0x7ff56b819000, 24576, PROT_READ) = 0
munmap(0x7ff56b82c000, 17595)           = 0
readlink("/proc", 0x7ffe5a81c690, 1023) = -1 EINVAL (Invalid argument)
readlink("/proc/self", "48689", 1023)   = 5
readlink("/proc/48689", 0x7ffe5a81c690, 1023) = -1 EINVAL (Invalid argument)
readlink("/proc/48689/exe", "/tmp/tools-only/tools/fdt_add_pu"..., 1023) = 36
readlink("/tmp", 0x7ffe5a81c690, 1023)  = -1 EINVAL (Invalid argument)
readlink("/tmp/tools-only", 0x7ffe5a81c690, 1023) = -1 EINVAL (Invalid argument)
readlink("/tmp/tools-only/tools", 0x7ffe5a81c690, 1023) = -1 EINVAL (Invalid argument)
readlink("/tmp/tools-only/tools/fdt_add_pubkey", 0x7ffe5a81c690, 1023) = -1 EINVAL (Invalid argument)
openat(AT_FDCWD, "/usr/lib/x86_64-linux-gnu/pkcs11/p11-kit-trust.so", O_RDONLY|O_CLOEXEC) = 4
read(4, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
newfstatat(4, "", {st_mode=S_IFREG|0644, st_size=253104, ...}, AT_EMPTY_PATH) = 0
mmap(NULL, 251584, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 4, 0) = 0x7ff56b3ed000
mmap(0x7ff56b3f8000, 106496, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0xb000) = 0x7ff56b3f8000
mmap(0x7ff56b412000, 57344, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x25000) = 0x7ff56b412000
mmap(0x7ff56b420000, 45056, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x33000) = 0x7ff56b420000
close(4)                                = 0
openat(AT_FDCWD, "/etc/ld.so.cache", O_RDONLY|O_CLOEXEC) = 4
newfstatat(4, "", {st_mode=S_IFREG|0644, st_size=17595, ...}, AT_EMPTY_PATH) = 0
mmap(NULL, 17595, PROT_READ, MAP_PRIVATE, 4, 0) = 0x7ff56b82c000
close(4)                                = 0
openat(AT_FDCWD, "/lib/x86_64-linux-gnu/libtasn1.so.6", O_RDONLY|O_CLOEXEC) = 4
read(4, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
newfstatat(4, "", {st_mode=S_IFREG|0644, st_size=83968, ...}, AT_EMPTY_PATH) = 0
mmap(NULL, 82472, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 4, 0) = 0x7ff56b3d8000
mmap(0x7ff56b3db000, 49152, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x3000) = 0x7ff56b3db000
mmap(0x7ff56b3e7000, 16384, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0xf000) = 0x7ff56b3e7000
mmap(0x7ff56b3eb000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x13000) = 0x7ff56b3eb000
close(4)                                = 0
mprotect(0x7ff56b3eb000, 4096, PROT_READ) = 0
mprotect(0x7ff56b420000, 40960, PROT_READ) = 0
munmap(0x7ff56b82c000, 17595)           = 0
getpid()                                = 48689
openat(AT_FDCWD, "/usr/lib/x86_64-linux-gnu/engines-3/rdrand.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.conf", O_RDONLY) = 4
newfstatat(4, "", {st_mode=S_IFREG|0644, st_size=501, ...}, AT_EMPTY_PATH) = 0
read(4, "# SoftHSM v2 configuration file\n"..., 4096) = 501
read(4, "", 4096)                       = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 4
newfstatat(4, "", {st_mode=S_IFDIR|0755, st_size=72, ...}, AT_EMPTY_PATH) = 0
brk(0x558a8feb9000)                     = 0x558a8feb9000
getdents64(4, 0x558a8fe90250 /* 3 entries */, 32768) = 104
newfstatat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa", {st_mode=S_IFDIR|0700, st_size=400, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(4, 0x558a8fe90250 /* 0 entries */, 32768) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 4
newfstatat(4, "", {st_mode=S_IFDIR|0700, st_size=400, ...}, AT_EMPTY_PATH) = 0
getdents64(4, 0x558a8fe983e0 /* 9 entries */, 32768) = 400
newfstatat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/token.object", {st_mode=S_IFREG|0600, st_size=320, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/token.lock", {st_mode=S_IFREG|0600, st_size=0, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/generation", {st_mode=S_IFREG|0600, st_size=8, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/66b57c97-dbb2-1e9b-c7b6-22d4a0d508db.object", {st_mode=S_IFREG|0600, st_size=3377, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/66b57c97-dbb2-1e9b-c7b6-22d4a0d508db.lock", {st_mode=S_IFREG|0600, st_size=0, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/b62e039a-fdc2-0d38-fb70-a53b83498308.object", {st_mode=S_IFREG|0600, st_size=1070, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/b62e039a-fdc2-0d38-fb70-a53b83498308.lock", {st_mode=S_IFREG|0600, st_size=0, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(4, 0x558a8fe983e0 /* 0 entries */, 32768) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/generation", O_RDWR|O_CREAT, 0600) = 4
fcntl(4, F_GETFL)                       = 0x8002 (flags O_RDWR|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_WRLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=8, ...}, AT_EMPTY_PATH) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=8, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\3", 4096)       = 8
lseek(4, 0, SEEK_SET)                   = 0
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
write(4, "\0\0\0\0\0\0\0\3", 8)         = 8
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/token.object", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=320, ...}, AT_EMPTY_PATH) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=320, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\20\0\0\0\0\200\0SI\0\0\0\0\0\0\0\3\0\0\0\0\0\0\0 "..., 4096) = 320
read(4, "", 4096)                       = 0
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 4
newfstatat(4, "", {st_mode=S_IFDIR|0700, st_size=400, ...}, AT_EMPTY_PATH) = 0
getdents64(4, 0x558a8fe983e0 /* 9 entries */, 32768) = 400
newfstatat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/token.object", {st_mode=S_IFREG|0600, st_size=320, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/token.lock", {st_mode=S_IFREG|0600, st_size=0, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/generation", {st_mode=S_IFREG|0600, st_size=8, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/66b57c97-dbb2-1e9b-c7b6-22d4a0d508db.object", {st_mode=S_IFREG|0600, st_size=3377, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/66b57c97-dbb2-1e9b-c7b6-22d4a0d508db.lock", {st_mode=S_IFREG|0600, st_size=0, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/b62e039a-fdc2-0d38-fb70-a53b83498308.object", {st_mode=S_IFREG|0600, st_size=1070, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/b62e039a-fdc2-0d38-fb70-a53b83498308.lock", {st_mode=S_IFREG|0600, st_size=0, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(4, 0x558a8fe983e0 /* 0 entries */, 32768) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/66b57c97-dbb2-1e9b-c7b6-22d4a0d508db.object", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=3377, ...}, AT_EMPTY_PATH) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=3377, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0'\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0\0\0\0\3"..., 4096) = 3377
read(4, "", 4096)                       = 0
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/b62e039a-fdc2-0d38-fb70-a53b83498308.object", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=1070, ...}, AT_EMPTY_PATH) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=1070, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\35\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0\0\0\0\2"..., 4096) = 1070
read(4, "", 4096)                       = 0
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/generation", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=8, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\3", 4096)       = 8
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/token.object", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=320, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\20\0\0\0\0\200\0SI\0\0\0\0\0\0\0\3\0\0\0\0\0\0\0 "..., 4096) = 320
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/generation", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=8, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\3", 4096)       = 8
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/token.object", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=320, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\20\0\0\0\0\200\0SI\0\0\0\0\0\0\0\3\0\0\0\0\0\0\0 "..., 4096) = 320
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/generation", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=8, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\3", 4096)       = 8
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/token.object", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=320, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\20\0\0\0\0\200\0SI\0\0\0\0\0\0\0\3\0\0\0\0\0\0\0 "..., 4096) = 320
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
futex(0x7ff56c02df00, FUTEX_WAKE_PRIVATE, 2147483647) = 0
getpid()                                = 48689
brk(0x558a8feda000)                     = 0x558a8feda000
brk(0x558a8fed9000)                     = 0x558a8fed9000
getrandom("\x23\x81\xd2\x34\x60\xca\x17\xf1\xe5\xa0\xf7\x14\xee\x76\xa1\x1d\xaa\x01\x4e\x47\x2b\x46\x90\xd9\x38\xa2\x84\xe4\x61\x4b\x2d\x2d"..., 48, 0) = 48
getpid()                                = 48689
getpid()                                = 48689
getpid()                                = 48689
getpid()                                = 48689
getpid()                                = 48689
getpid()                                = 48689
getpid()                                = 48689
getpid()                                = 48689
getpid()                                = 48689
getpid()                                = 48689
getpid()                                = 48689
futex(0x7ff56b74273c, FUTEX_WAKE_PRIVATE, 2147483647) = 0
getpid()                                = 48689
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/generation", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=8, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\3", 4096)       = 8
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/token.object", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=320, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\20\0\0\0\0\200\0SI\0\0\0\0\0\0\0\3\0\0\0\0\0\0\0 "..., 4096) = 320
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/generation", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=8, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\3", 4096)       = 8
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/token.object", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=320, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\20\0\0\0\0\200\0SI\0\0\0\0\0\0\0\3\0\0\0\0\0\0\0 "..., 4096) = 320
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/generation", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=8, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\3", 4096)       = 8
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/token.object", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=320, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\20\0\0\0\0\200\0SI\0\0\0\0\0\0\0\3\0\0\0\0\0\0\0 "..., 4096) = 320
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
openat(AT_FDCWD, "/etc/localtime", O_RDONLY|O_CLOEXEC) = 4
newfstatat(4, "", {st_mode=S_IFREG|0644, st_size=114, ...}, AT_EMPTY_PATH) = 0
newfstatat(4, "", {st_mode=S_IFREG|0644, st_size=114, ...}, AT_EMPTY_PATH) = 0
read(4, "TZif2\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 4096) = 114
lseek(4, -60, SEEK_CUR)                 = 54
read(4, "TZif2\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 4096) = 60
close(4)                                = 0
getpid()                                = 48689
getpid()                                = 48689
getpid()                                = 48689
getpid()                                = 48689
getpid()                                = 48689
getpid()                                = 48689
getpid()                                = 48689
getpid()                                = 48689
getpid()                                = 48689
getpid()                                = 48689
getpid()                                = 48689
getpid()                                = 48689
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/generation", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=8, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\3", 4096)       = 8
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/generation", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=8, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\3", 4096)       = 8
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/66b57c97-dbb2-1e9b-c7b6-22d4a0d508db.object", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=3377, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0'\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0\0\0\0\3"..., 4096) = 3377
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/generation", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=8, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\3", 4096)       = 8
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/b62e039a-fdc2-0d38-fb70-a53b83498308.object", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=1070, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\35\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0\0\0\0\2"..., 4096) = 1070
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
getpid()                                = 48689
getpid()                                = 48689
getpid()                                = 48689
getpid()                                = 48689
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/generation", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=8, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\3", 4096)       = 8
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/token.object", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=320, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\20\0\0\0\0\200\0SI\0\0\0\0\0\0\0\3\0\0\0\0\0\0\0 "..., 4096) = 320
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/generation", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=8, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\3", 4096)       = 8
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/token.object", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=320, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\20\0\0\0\0\200\0SI\0\0\0\0\0\0\0\3\0\0\0\0\0\0\0 "..., 4096) = 320
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/generation", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=8, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\3", 4096)       = 8
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/token.object", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=320, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\20\0\0\0\0\200\0SI\0\0\0\0\0\0\0\3\0\0\0\0\0\0\0 "..., 4096) = 320
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
getpid()                                = 48689
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/generation", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=8, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\3", 4096)       = 8
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/token.object", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=320, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\20\0\0\0\0\200\0SI\0\0\0\0\0\0\0\3\0\0\0\0\0\0\0 "..., 4096) = 320
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
getpid()                                = 48689
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/token.object", O_RDWR|O_CREAT, 0600) = 4
fcntl(4, F_GETFL)                       = 0x8002 (flags O_RDWR|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_WRLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/token.lock", O_WRONLY|O_CREAT|O_TRUNC, 0600) = 5
fcntl(5, F_GETFL)                       = 0x8001 (flags O_WRONLY|O_LARGEFILE)
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=320, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\20\0\0\0\0\200\0SI\0\0\0\0\0\0\0\3\0\0\0\0\0\0\0 "..., 4096) = 320
lseek(4, 0, SEEK_SET)                   = 0
ftruncate(4, 0)                         = 0
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(5)                                = 0
write(4, "\0\0\0\0\0\0\0\21\0\0\0\0\200\0SI\0\0\0\0\0\0\0\3\0\0\0\0\0\0\0 "..., 320) = 320
close(4)                                = 0
getpid()                                = 48689
getpid()                                = 48689
getpid()                                = 48689
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/generation", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=8, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\3", 4096)       = 8
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/generation", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=8, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\3", 4096)       = 8
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/66b57c97-dbb2-1e9b-c7b6-22d4a0d508db.object", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=3377, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0'\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0\0\0\0\3"..., 4096) = 3377
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/generation", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=8, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\3", 4096)       = 8
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/b62e039a-fdc2-0d38-fb70-a53b83498308.object", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=1070, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\35\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0\0\0\0\2"..., 4096) = 1070
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
getpid()                                = 48689
getpid()                                = 48689
newfstatat(AT_FDCWD, "pkcs11:object=prod;type=public", 0x7ffe5a81cce0, 0) = -1 ENOENT (No such file or directory)
getpid()                                = 48689
getpid()                                = 48689
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/generation", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=8, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\3", 4096)       = 8
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/generation", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=8, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\3", 4096)       = 8
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/66b57c97-dbb2-1e9b-c7b6-22d4a0d508db.object", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=3377, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0'\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0\0\0\0\3"..., 4096) = 3377
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/generation", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=8, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\3", 4096)       = 8
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/b62e039a-fdc2-0d38-fb70-a53b83498308.object", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=1070, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\35\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0\0\0\0\2"..., 4096) = 1070
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
getpid()                                = 48689
getpid()                                = 48689
getpid()                                = 48689
getpid()                                = 48689
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/generation", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=8, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\3", 4096)       = 8
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/b62e039a-fdc2-0d38-fb70-a53b83498308.object", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=1070, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\35\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0\0\0\0\2"..., 4096) = 1070
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
getpid()                                = 48689
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/generation", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=8, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\3", 4096)       = 8
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/b62e039a-fdc2-0d38-fb70-a53b83498308.object", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=1070, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\35\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0\0\0\0\2"..., 4096) = 1070
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
getpid()                                = 48689
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/generation", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=8, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\3", 4096)       = 8
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/b62e039a-fdc2-0d38-fb70-a53b83498308.object", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=1070, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\35\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0\0\0\0\2"..., 4096) = 1070
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
getpid()                                = 48689
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/generation", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=8, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\3", 4096)       = 8
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/b62e039a-fdc2-0d38-fb70-a53b83498308.object", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=1070, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\35\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0\0\0\0\2"..., 4096) = 1070
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
getpid()                                = 48689
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/generation", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=8, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\3", 4096)       = 8
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
openat(AT_FDCWD, "/tmp/binmant.ls2depar/testFitSignPKCS11ProviderObject.softhsm2.tokens/2e235ba9-5b95-d4ce-833b-50c35e97e0fa/b62e039a-fdc2-0d38-fb70-a53b83498308.object", O_RDONLY) = 4
fcntl(4, F_GETFL)                       = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
newfstatat(4, "", {st_mode=S_IFREG|0600, st_size=1070, ...}, AT_EMPTY_PATH) = 0
read(4, "\0\0\0\0\0\0\0\35\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0\0\0\0\2"..., 4096) = 1070
fcntl(4, F_SETLK, {l_type=F_UNLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
close(4)                                = 0
getpid()                                = 48689
--- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=0x8} ---
+++ killed by SIGSEGV (core dumped) +++
Segmentation fault (core dumped)

(venv) qschulz@990db8df1886:~$ valgrind /tmp/tools-only/tools/fdt_add_pubkey -a sha256,rsa4096 -k pkcs11:object=prod -n test_key -r conf /tmp/binman.n9cbg9ky/pubkey.dtb
==49012== Memcheck, a memory error detector
==49012== Copyright (C) 2002-2022, and GNU GPL'd, by Julian Seward et al.
==49012== Using Valgrind-3.19.0 and LibVEX; rerun with -h for copyright info
==49012== Command: /tmp/tools-only/tools/fdt_add_pubkey -a sha256,rsa4096 -k pkcs11:object=prod -n test_key -r conf /tmp/binman.n9cbg9ky/pubkey.dtb
==49012==
==49012== Invalid read of size 4
==49012==    at 0x555D278: ??? (in /usr/lib/x86_64-linux-gnu/softhsm/libsofthsm2.so)
==49012==    by 0x55313E8: C_CloseSession (in /usr/lib/x86_64-linux-gnu/softhsm/libsofthsm2.so)
==49012==    by 0x541189A: ??? (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x53F749F: ??? (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x538735F: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x539EAEB: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x539EC04: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x539F534: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x53A5AFB: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x539AA3F: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x4B3F1C4: ??? (in /usr/lib/x86_64-linux-gnu/libcrypto.so.3)
==49012==    by 0x4BB14BF: OPENSSL_sk_pop_free (in /usr/lib/x86_64-linux-gnu/libcrypto.so.3)
==49012==  Address 0x4ff6a48 is 136 bytes inside a block of size 144 free'd
==49012==    at 0x484499B: operator delete(void*, unsigned long) (vg_replace_malloc.c:935)
==49012==    by 0x4DC855C: __run_exit_handlers (exit.c:116)
==49012==    by 0x4DC8699: exit (exit.c:146)
==49012==    by 0x112F4F: main (in /tmp/tools-only/tools/fdt_add_pubkey)
==49012==  Block was alloc'd at
==49012==    at 0x4841F2F: operator new(unsigned long) (vg_replace_malloc.c:422)
==49012==    by 0x555D3B9: ??? (in /usr/lib/x86_64-linux-gnu/softhsm/libsofthsm2.so)
==49012==    by 0x5531138: C_Initialize (in /usr/lib/x86_64-linux-gnu/softhsm/libsofthsm2.so)
==49012==    by 0x5410B58: ??? (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x5410D2C: ??? (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x5413AD4: p11_kit_modules_initialize (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x53F97E7: ??? (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x5385E6F: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x538B48B: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x539A708: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x53A7DCA: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x4BB1C10: OSSL_STORE_open_ex (in /usr/lib/x86_64-linux-gnu/libcrypto.so.3)
==49012==
==49012== Invalid read of size 1
==49012==    at 0x55313EF: C_CloseSession (in /usr/lib/x86_64-linux-gnu/softhsm/libsofthsm2.so)
==49012==  Address 0x4ff69c8 is 8 bytes inside a block of size 144 free'd
==49012==    at 0x484499B: operator delete(void*, unsigned long) (vg_replace_malloc.c:935)
==49012==    by 0x4DC855C: __run_exit_handlers (exit.c:116)
==49012==    by 0x4DC8699: exit (exit.c:146)
==49012==    by 0x112F4F: main (in /tmp/tools-only/tools/fdt_add_pubkey)
==49012==  Block was alloc'd at
==49012==    at 0x4841F2F: operator new(unsigned long) (vg_replace_malloc.c:422)
==49012==    by 0x555D3B9: ??? (in /usr/lib/x86_64-linux-gnu/softhsm/libsofthsm2.so)
==49012==    by 0x5531138: C_Initialize (in /usr/lib/x86_64-linux-gnu/softhsm/libsofthsm2.so)
==49012==    by 0x5410B58: ??? (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x5410D2C: ??? (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x5413AD4: p11_kit_modules_initialize (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x53F97E7: ??? (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x5385E6F: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x538B48B: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x539A708: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x53A7DCA: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x4BB1C10: OSSL_STORE_open_ex (in /usr/lib/x86_64-linux-gnu/libcrypto.so.3)
==49012==
==49012== Invalid read of size 1
==49012==    at 0x55313EF: C_CloseSession (in /usr/lib/x86_64-linux-gnu/softhsm/libsofthsm2.so)
==49012==    by 0x1: ???
==49012==    by 0x541189A: ??? (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x53F749F: ??? (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x538735F: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x539EAEB: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x539EC04: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x539F534: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x53A5AFB: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x539AA3F: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x4B3F1C4: ??? (in /usr/lib/x86_64-linux-gnu/libcrypto.so.3)
==49012==    by 0x4BB14BF: OPENSSL_sk_pop_free (in /usr/lib/x86_64-linux-gnu/libcrypto.so.3)
==49012==  Address 0x4ff69c8 is 8 bytes inside a block of size 144 free'd
==49012==    at 0x484499B: operator delete(void*, unsigned long) (vg_replace_malloc.c:935)
==49012==    by 0x4DC855C: __run_exit_handlers (exit.c:116)
==49012==    by 0x4DC8699: exit (exit.c:146)
==49012==    by 0x112F4F: main (in /tmp/tools-only/tools/fdt_add_pubkey)
==49012==  Block was alloc'd at
==49012==    at 0x4841F2F: operator new(unsigned long) (vg_replace_malloc.c:422)
==49012==    by 0x555D3B9: ??? (in /usr/lib/x86_64-linux-gnu/softhsm/libsofthsm2.so)
==49012==    by 0x5531138: C_Initialize (in /usr/lib/x86_64-linux-gnu/softhsm/libsofthsm2.so)
==49012==    by 0x5410B58: ??? (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x5410D2C: ??? (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x5413AD4: p11_kit_modules_initialize (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x53F97E7: ??? (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x5385E6F: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x538B48B: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x539A708: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x53A7DCA: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x4BB1C10: OSSL_STORE_open_ex (in /usr/lib/x86_64-linux-gnu/libcrypto.so.3)
==49012==
==49012== Invalid read of size 4
==49012==    at 0x555D278: ??? (in /usr/lib/x86_64-linux-gnu/softhsm/libsofthsm2.so)
==49012==    by 0x55313E8: C_CloseSession (in /usr/lib/x86_64-linux-gnu/softhsm/libsofthsm2.so)
==49012==    by 0x5410819: ??? (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x54116C9: ??? (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x5413CA1: p11_kit_modules_finalize (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x53F95B3: ??? (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x538605F: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x538B7AE: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x539AA7B: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x4B3F1C4: ??? (in /usr/lib/x86_64-linux-gnu/libcrypto.so.3)
==49012==    by 0x4BB14BF: OPENSSL_sk_pop_free (in /usr/lib/x86_64-linux-gnu/libcrypto.so.3)
==49012==    by 0x4B3E792: ??? (in /usr/lib/x86_64-linux-gnu/libcrypto.so.3)
==49012==  Address 0x4ff6a48 is 136 bytes inside a block of size 144 free'd
==49012==    at 0x484499B: operator delete(void*, unsigned long) (vg_replace_malloc.c:935)
==49012==    by 0x4DC855C: __run_exit_handlers (exit.c:116)
==49012==    by 0x4DC8699: exit (exit.c:146)
==49012==    by 0x112F4F: main (in /tmp/tools-only/tools/fdt_add_pubkey)
==49012==  Block was alloc'd at
==49012==    at 0x4841F2F: operator new(unsigned long) (vg_replace_malloc.c:422)
==49012==    by 0x555D3B9: ??? (in /usr/lib/x86_64-linux-gnu/softhsm/libsofthsm2.so)
==49012==    by 0x5531138: C_Initialize (in /usr/lib/x86_64-linux-gnu/softhsm/libsofthsm2.so)
==49012==    by 0x5410B58: ??? (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x5410D2C: ??? (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x5413AD4: p11_kit_modules_initialize (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x53F97E7: ??? (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x5385E6F: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x538B48B: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x539A708: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x53A7DCA: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x4BB1C10: OSSL_STORE_open_ex (in /usr/lib/x86_64-linux-gnu/libcrypto.so.3)
==49012==
==49012== Invalid read of size 1
==49012==    at 0x55313EF: C_CloseSession (in /usr/lib/x86_64-linux-gnu/softhsm/libsofthsm2.so)
==49012==    by 0x4FDCB9F: ???
==49012==    by 0x5410819: ??? (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x54116C9: ??? (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x5413CA1: p11_kit_modules_finalize (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x53F95B3: ??? (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x538605F: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x538B7AE: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x539AA7B: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x4B3F1C4: ??? (in /usr/lib/x86_64-linux-gnu/libcrypto.so.3)
==49012==    by 0x4BB14BF: OPENSSL_sk_pop_free (in /usr/lib/x86_64-linux-gnu/libcrypto.so.3)
==49012==    by 0x4B3E792: ??? (in /usr/lib/x86_64-linux-gnu/libcrypto.so.3)
==49012==  Address 0x4ff69c8 is 8 bytes inside a block of size 144 free'd
==49012==    at 0x484499B: operator delete(void*, unsigned long) (vg_replace_malloc.c:935)
==49012==    by 0x4DC855C: __run_exit_handlers (exit.c:116)
==49012==    by 0x4DC8699: exit (exit.c:146)
==49012==    by 0x112F4F: main (in /tmp/tools-only/tools/fdt_add_pubkey)
==49012==  Block was alloc'd at
==49012==    at 0x4841F2F: operator new(unsigned long) (vg_replace_malloc.c:422)
==49012==    by 0x555D3B9: ??? (in /usr/lib/x86_64-linux-gnu/softhsm/libsofthsm2.so)
==49012==    by 0x5531138: C_Initialize (in /usr/lib/x86_64-linux-gnu/softhsm/libsofthsm2.so)
==49012==    by 0x5410B58: ??? (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x5410D2C: ??? (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x5413AD4: p11_kit_modules_initialize (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x53F97E7: ??? (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x5385E6F: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x538B48B: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x539A708: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x53A7DCA: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x4BB1C10: OSSL_STORE_open_ex (in /usr/lib/x86_64-linux-gnu/libcrypto.so.3)
==49012==
==49012== Invalid read of size 4
==49012==    at 0x555D278: ??? (in /usr/lib/x86_64-linux-gnu/softhsm/libsofthsm2.so)
==49012==    by 0x5531158: C_Finalize (in /usr/lib/x86_64-linux-gnu/softhsm/libsofthsm2.so)
==49012==    by 0x54114F6: ??? (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x541169A: ??? (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x5413CA1: p11_kit_modules_finalize (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x53F95B3: ??? (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x538605F: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x538B7AE: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x539AA7B: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x4B3F1C4: ??? (in /usr/lib/x86_64-linux-gnu/libcrypto.so.3)
==49012==    by 0x4BB14BF: OPENSSL_sk_pop_free (in /usr/lib/x86_64-linux-gnu/libcrypto.so.3)
==49012==    by 0x4B3E792: ??? (in /usr/lib/x86_64-linux-gnu/libcrypto.so.3)
==49012==  Address 0x4ff6a48 is 136 bytes inside a block of size 144 free'd
==49012==    at 0x484499B: operator delete(void*, unsigned long) (vg_replace_malloc.c:935)
==49012==    by 0x4DC855C: __run_exit_handlers (exit.c:116)
==49012==    by 0x4DC8699: exit (exit.c:146)
==49012==    by 0x112F4F: main (in /tmp/tools-only/tools/fdt_add_pubkey)
==49012==  Block was alloc'd at
==49012==    at 0x4841F2F: operator new(unsigned long) (vg_replace_malloc.c:422)
==49012==    by 0x555D3B9: ??? (in /usr/lib/x86_64-linux-gnu/softhsm/libsofthsm2.so)
==49012==    by 0x5531138: C_Initialize (in /usr/lib/x86_64-linux-gnu/softhsm/libsofthsm2.so)
==49012==    by 0x5410B58: ??? (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x5410D2C: ??? (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x5413AD4: p11_kit_modules_initialize (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x53F97E7: ??? (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x5385E6F: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x538B48B: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x539A708: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x53A7DCA: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x4BB1C10: OSSL_STORE_open_ex (in /usr/lib/x86_64-linux-gnu/libcrypto.so.3)
==49012==
==49012== Invalid read of size 1
==49012==    at 0x55502EA: ??? (in /usr/lib/x86_64-linux-gnu/softhsm/libsofthsm2.so)
==49012==    by 0x5531163: C_Finalize (in /usr/lib/x86_64-linux-gnu/softhsm/libsofthsm2.so)
==49012==    by 0x54114F6: ??? (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x541169A: ??? (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x5413CA1: p11_kit_modules_finalize (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x53F95B3: ??? (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x538605F: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x538B7AE: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x539AA7B: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x4B3F1C4: ??? (in /usr/lib/x86_64-linux-gnu/libcrypto.so.3)
==49012==    by 0x4BB14BF: OPENSSL_sk_pop_free (in /usr/lib/x86_64-linux-gnu/libcrypto.so.3)
==49012==    by 0x4B3E792: ??? (in /usr/lib/x86_64-linux-gnu/libcrypto.so.3)
==49012==  Address 0x4ff69c8 is 8 bytes inside a block of size 144 free'd
==49012==    at 0x484499B: operator delete(void*, unsigned long) (vg_replace_malloc.c:935)
==49012==    by 0x4DC855C: __run_exit_handlers (exit.c:116)
==49012==    by 0x4DC8699: exit (exit.c:146)
==49012==    by 0x112F4F: main (in /tmp/tools-only/tools/fdt_add_pubkey)
==49012==  Block was alloc'd at
==49012==    at 0x4841F2F: operator new(unsigned long) (vg_replace_malloc.c:422)
==49012==    by 0x555D3B9: ??? (in /usr/lib/x86_64-linux-gnu/softhsm/libsofthsm2.so)
==49012==    by 0x5531138: C_Initialize (in /usr/lib/x86_64-linux-gnu/softhsm/libsofthsm2.so)
==49012==    by 0x5410B58: ??? (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x5410D2C: ??? (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x5413AD4: p11_kit_modules_initialize (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x53F97E7: ??? (in /usr/lib/x86_64-linux-gnu/libp11-kit.so.0.3.0)
==49012==    by 0x5385E6F: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x538B48B: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x539A708: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x53A7DCA: ??? (in /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so)
==49012==    by 0x4BB1C10: OSSL_STORE_open_ex (in /usr/lib/x86_64-linux-gnu/libcrypto.so.3)
==49012==
==49012==
==49012== HEAP SUMMARY:
==49012==     in use at exit: 103,402 bytes in 63 blocks
==49012==   total heap usage: 14,342 allocs, 14,279 frees, 1,626,168 bytes allocated
==49012==
==49012== LEAK SUMMARY:
==49012==    definitely lost: 216 bytes in 3 blocks
==49012==    indirectly lost: 10,976 bytes in 25 blocks
==49012==      possibly lost: 0 bytes in 0 blocks
==49012==    still reachable: 92,210 bytes in 35 blocks
==49012==         suppressed: 0 bytes in 0 blocks
==49012== Rerun with --leak-check=full to see details of leaked memory
==49012==
==49012== For lists of detected and suppressed errors, rerun with: -s
==49012== ERROR SUMMARY: 10 errors from 7 contexts (suppressed: 0 from 0)

[1] https://lore.kernel.org/u-boot/20261029201348.730274-2-ekovsky@redhat.com/
[2] https://lore.kernel.org/u-boot/20261029201348.730274-4-ekovsky@redhat.com/

Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
Eddie Kovsky (1):
      Add pkcs11-provider package to build dependencies

Konrad Vité (1):
      binman: test: add OpenSSL provider for unit tests

Quentin Schulz (5):
      binman: test: make a test sign with a path with a colon in it
      lib: rsa: add support for OpenSSL providers
      binman: update KEYDIR description
      binman: test: factor out SoftHSM setup
      binman: test: test signing FIT with OpenSSL providers

 doc/build/gcc.rst                                  |   4 +-
 lib/rsa/rsa-sign.c                                 | 362 ++++++++++++++++++-
 tools/binman/binman.rst                            |  12 +-
 tools/binman/ftest.py                              | 281 ++++++++++++---
 tools/binman/test/Makefile                         |   6 +-
 tools/binman/test/fit/.gitignore                   |   1 +
 tools/binman/test/fit/dummy-provider.c             | 397 +++++++++++++++++++++
 tools/binman/test/fit/openssl_provider.conf        |  15 +
 tools/binman/test/fit/openssl_provider_dummy.conf  |  16 +
 tools/binman/test/fit/signature_provider.dts       |  98 +++++
 .../binman/test/fit/signature_provider_pkcs11.dts  |  98 +++++
 tools/docker/Dockerfile                            |   1 +
 12 files changed, 1219 insertions(+), 72 deletions(-)
---
base-commit: c8a54adbf40142d0783504674bec4ea717939f3d
base-tree: https://git.u-boot-project.org/u-boot/custodians/u-boot-rockchip.git openssl-providers
change-id: 20261203-openssl-providers-855961f86361

Best regards,
--  
Quentin Schulz <quentin.schulz@cherry.de>

